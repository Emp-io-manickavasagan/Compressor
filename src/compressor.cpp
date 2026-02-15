#include "compressor.h"
#include <QFileDialog>
#include <QMessageBox>
#include <QFile>
#include <QFileInfo>
#include <QDateTime>
#include <zstd.h>
#include <cstring>

// ============================================================================
// CompressionWorker Implementation
// ============================================================================

CompressionWorker::CompressionWorker(const QString& input, const QString& output, bool compress)
    : inputFile(input), outputFile(output), isCompress(compress) {}

void CompressionWorker::process() {
    if (isCompress) {
        // Compression
        QFile inFile(inputFile);
        if (!inFile.open(QIODevice::ReadOnly)) {
            emit logMessage("Error: Cannot open input file");
            emit finished(false);
            return;
        }
        
        qint64 originalSize = inFile.size();
        emit logMessage(QString("Original size: %1 bytes (%2 MB)")
            .arg(originalSize)
            .arg(originalSize / 1024.0 / 1024.0, 0, 'f', 2));
        emit logMessage("Compression level: 19 (High)");
        emit logMessage("Threads: ALL CPU cores");
        
        QByteArray inputData = inFile.readAll();
        inFile.close();
        
        QDateTime startTime = QDateTime::currentDateTime();
        
        size_t compressBound = ZSTD_compressBound(inputData.size());
        QByteArray compressedData(compressBound, 0);
        
        ZSTD_CCtx* cctx = ZSTD_createCCtx();
        ZSTD_CCtx_setParameter(cctx, ZSTD_c_compressionLevel, 19);
        ZSTD_CCtx_setParameter(cctx, ZSTD_c_nbWorkers, 0); // 0 = auto-detect threads
        
        size_t compressedSize = ZSTD_compress2(cctx,
            compressedData.data(), compressedData.size(),
            inputData.constData(), inputData.size());
        
        ZSTD_freeCCtx(cctx);
        
        if (ZSTD_isError(compressedSize)) {
            emit logMessage(QString("Error: %1").arg(ZSTD_getErrorName(compressedSize)));
            emit finished(false);
            return;
        }
        
        compressedData.resize(compressedSize);
        
        QFile outFile(outputFile);
        if (!outFile.open(QIODevice::WriteOnly)) {
            emit logMessage("Error: Cannot write output file");
            emit finished(false);
            return;
        }
        
        outFile.write(compressedData);
        outFile.close();
        
        qint64 elapsed = startTime.msecsTo(QDateTime::currentDateTime());
        double elapsedSec = elapsed / 1000.0;
        
        emit logMessage("\n" + QString("=").repeated(50));
        emit logMessage("COMPRESSION COMPLETE");
        emit logMessage(QString("=").repeated(50));
        emit logMessage(QString("Compressed size: %1 bytes (%2 MB)")
            .arg(compressedSize)
            .arg(compressedSize / 1024.0 / 1024.0, 0, 'f', 2));
        emit logMessage(QString("Compression ratio: %1%")
            .arg(100.0 * compressedSize / originalSize, 0, 'f', 2));
        emit logMessage(QString("Time: %1 seconds").arg(elapsedSec, 0, 'f', 2));
        emit logMessage(QString("Speed: %1 MB/s")
            .arg(originalSize / elapsedSec / 1024.0 / 1024.0, 0, 'f', 2));
        
        emit finished(true);
        
    } else {
        // Decompression
        QFile inFile(inputFile);
        if (!inFile.open(QIODevice::ReadOnly)) {
            emit logMessage("Error: Cannot open input file");
            emit finished(false);
            return;
        }
        
        qint64 compressedSize = inFile.size();
        QByteArray compressedData = inFile.readAll();
        inFile.close();
        
        QDateTime startTime = QDateTime::currentDateTime();
        
        unsigned long long decompressedSize = ZSTD_getFrameContentSize(
            compressedData.constData(), compressedData.size());
        
        if (decompressedSize == ZSTD_CONTENTSIZE_ERROR || 
            decompressedSize == ZSTD_CONTENTSIZE_UNKNOWN) {
            emit logMessage("Error: Cannot determine decompressed size");
            emit finished(false);
            return;
        }
        
        QByteArray decompressedData(decompressedSize, 0);
        
        size_t result = ZSTD_decompress(
            decompressedData.data(), decompressedData.size(),
            compressedData.constData(), compressedData.size());
        
        if (ZSTD_isError(result)) {
            emit logMessage(QString("Error: %1").arg(ZSTD_getErrorName(result)));
            emit finished(false);
            return;
        }
        
        QFile outFile(outputFile);
        if (!outFile.open(QIODevice::WriteOnly)) {
            emit logMessage("Error: Cannot write output file");
            emit finished(false);
            return;
        }
        
        outFile.write(decompressedData);
        outFile.close();
        
        qint64 elapsed = startTime.msecsTo(QDateTime::currentDateTime());
        double elapsedSec = elapsed / 1000.0;
        
        emit logMessage("\n" + QString("=").repeated(50));
        emit logMessage("DECOMPRESSION COMPLETE");
        emit logMessage(QString("=").repeated(50));
        emit logMessage(QString("Compressed size: %1 bytes").arg(compressedSize));
        emit logMessage(QString("Decompressed size: %1 bytes").arg(decompressedSize));
        emit logMessage(QString("Time: %1 seconds").arg(elapsedSec, 0, 'f', 2));
        emit logMessage(QString("Speed: %1 MB/s")
            .arg(decompressedSize / elapsedSec / 1024.0 / 1024.0, 0, 'f', 2));
        
        emit finished(true);
    }
}

// ============================================================================
// CompressionGUI Implementation
// ============================================================================

CompressionGUI::CompressionGUI(QWidget *parent)
    : QMainWindow(parent) {
    
    setWindowTitle("High Efficiency Compression (ZSTD)");
    resize(800, 600);
    
    tabWidget = new QTabWidget(this);
    setCentralWidget(tabWidget);
    
    setupCompressTab();
    setupDecompressTab();
}

CompressionGUI::~CompressionGUI() {}

void CompressionGUI::setupCompressTab() {
    compressTab = new QWidget();
    QVBoxLayout* layout = new QVBoxLayout(compressTab);
    
    compressInputEdit = new QLineEdit();
    layout->addWidget(compressInputEdit);
    
    QPushButton* browseInputBtn = new QPushButton("Browse Input");
    connect(browseInputBtn, &QPushButton::clicked, this, &CompressionGUI::browseCompressInput);
    layout->addWidget(browseInputBtn);
    
    compressOutputEdit = new QLineEdit();
    layout->addWidget(compressOutputEdit);
    
    QPushButton* browseOutputBtn = new QPushButton("Browse Output");
    connect(browseOutputBtn, &QPushButton::clicked, this, &CompressionGUI::browseCompressOutput);
    layout->addWidget(browseOutputBtn);
    
    compressButton = new QPushButton("Compress");
    connect(compressButton, &QPushButton::clicked, this, &CompressionGUI::startCompress);
    layout->addWidget(compressButton);
    
    compressLog = new QTextEdit();
    compressLog->setReadOnly(true);
    layout->addWidget(compressLog);
    
    tabWidget->addTab(compressTab, "Compress");
}

void CompressionGUI::setupDecompressTab() {
    decompressTab = new QWidget();
    QVBoxLayout* layout = new QVBoxLayout(decompressTab);
    
    decompressInputEdit = new QLineEdit();
    layout->addWidget(decompressInputEdit);
    
    QPushButton* browseInputBtn = new QPushButton("Browse Input");
    connect(browseInputBtn, &QPushButton::clicked, this, &CompressionGUI::browseDecompressInput);
    layout->addWidget(browseInputBtn);
    
    decompressOutputEdit = new QLineEdit();
    layout->addWidget(decompressOutputEdit);
    
    QPushButton* browseOutputBtn = new QPushButton("Browse Output");
    connect(browseOutputBtn, &QPushButton::clicked, this, &CompressionGUI::browseDecompressOutput);
    layout->addWidget(browseOutputBtn);
    
    decompressButton = new QPushButton("Decompress");
    connect(decompressButton, &QPushButton::clicked, this, &CompressionGUI::startDecompress);
    layout->addWidget(decompressButton);
    
    decompressLog = new QTextEdit();
    decompressLog->setReadOnly(true);
    layout->addWidget(decompressLog);
    
    tabWidget->addTab(decompressTab, "Decompress");
}

void CompressionGUI::browseCompressInput() {
    QString file = QFileDialog::getOpenFileName(this, "Select Input File");
    if (!file.isEmpty()) {
        compressInputEdit->setText(file);
        compressOutputEdit->setText(file + ".zst");
    }
}

void CompressionGUI::browseCompressOutput() {
    QString file = QFileDialog::getSaveFileName(this, "Select Output File", "", "ZSTD Files (*.zst)");
    if (!file.isEmpty()) {
        compressOutputEdit->setText(file);
    }
}

void CompressionGUI::browseDecompressInput() {
    QString file = QFileDialog::getOpenFileName(this, "Select Input File");
    if (!file.isEmpty()) {
        decompressInputEdit->setText(file);
        decompressOutputEdit->setText(file + "_decompressed");
    }
}

void CompressionGUI::browseDecompressOutput() {
    QString file = QFileDialog::getSaveFileName(this, "Select Output File");
    if (!file.isEmpty()) {
        decompressOutputEdit->setText(file);
    }
}

void CompressionGUI::startCompress() {
    QString input = compressInputEdit->text();
    QString output = compressOutputEdit->text();
    
    if (input.isEmpty() || output.isEmpty()) {
        QMessageBox::warning(this, "Error", "Please select input and output files");
        return;
    }
    
    compressLog->clear();
    compressButton->setEnabled(false);
    
    QThread* thread = new QThread;
    CompressionWorker* worker = new CompressionWorker(input, output, true);
    worker->moveToThread(thread);
    
    connect(thread, &QThread::started, worker, &CompressionWorker::process);
    connect(worker, &CompressionWorker::logMessage, this, &CompressionGUI::appendCompressLog);
    connect(worker, &CompressionWorker::finished, thread, &QThread::quit);
    connect(worker, &CompressionWorker::finished, worker, &CompressionWorker::deleteLater);
    connect(thread, &QThread::finished, thread, &QThread::deleteLater);
    connect(worker, &CompressionWorker::finished, [this]() {
        compressButton->setEnabled(true);
    });
    
    thread->start();
}

void CompressionGUI::startDecompress() {
    QString input = decompressInputEdit->text();
    QString output = decompressOutputEdit->text();
    
    if (input.isEmpty() || output.isEmpty()) {
        QMessageBox::warning(this, "Error", "Please select input and output files");
        return;
    }
    
    decompressLog->clear();
    decompressButton->setEnabled(false);
    
    QThread* thread = new QThread;
    CompressionWorker* worker = new CompressionWorker(input, output, false);
    worker->moveToThread(thread);
    
    connect(thread, &QThread::started, worker, &CompressionWorker::process);
    connect(worker, &CompressionWorker::logMessage, this, &CompressionGUI::appendDecompressLog);
    connect(worker, &CompressionWorker::finished, thread, &QThread::quit);
    connect(worker, &CompressionWorker::finished, worker, &CompressionWorker::deleteLater);
    connect(thread, &QThread::finished, thread, &QThread::deleteLater);
    connect(worker, &CompressionWorker::finished, [this]() {
        decompressButton->setEnabled(true);
    });
    
    thread->start();
}

void CompressionGUI::appendCompressLog(const QString& message) {
    compressLog->append(message);
}

void CompressionGUI::appendDecompressLog(const QString& message) {
    decompressLog->append(message);
}
