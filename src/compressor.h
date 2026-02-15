#ifndef COMPRESSOR_H
#define COMPRESSOR_H

#include <QMainWindow>
#include <QTabWidget>
#include <QLineEdit>
#include <QTextEdit>
#include <QPushButton>
#include <QVBoxLayout>
#include <QHBoxLayout>
#include <QString>
#include <QThread>
#include <QObject>

class CompressionWorker : public QObject {
    Q_OBJECT
public:
    explicit CompressionWorker(const QString& input, const QString& output, bool compress);
    
public slots:
    void process();
    
signals:
    void logMessage(const QString& message);
    void finished(bool success);
    
private:
    QString inputFile;
    QString outputFile;
    bool isCompress;
};

class CompressionGUI : public QMainWindow {
    Q_OBJECT
    
public:
    explicit CompressionGUI(QWidget *parent = nullptr);
    ~CompressionGUI();
    
private slots:
    void browseCompressInput();
    void browseCompressOutput();
    void browseDecompressInput();
    void browseDecompressOutput();
    void startCompress();
    void startDecompress();
    void appendCompressLog(const QString& message);
    void appendDecompressLog(const QString& message);
    
private:
    void setupCompressTab();
    void setupDecompressTab();
    
    QTabWidget* tabWidget;
    
    // Compress tab widgets
    QWidget* compressTab;
    QLineEdit* compressInputEdit;
    QLineEdit* compressOutputEdit;
    QTextEdit* compressLog;
    QPushButton* compressButton;
    
    // Decompress tab widgets
    QWidget* decompressTab;
    QLineEdit* decompressInputEdit;
    QLineEdit* decompressOutputEdit;
    QTextEdit* decompressLog;
    QPushButton* decompressButton;
};

#endif // COMPRESSOR_H
