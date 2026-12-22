#ifndef DETAILSINFODIALOG_H
#define DETAILSINFODIALOG_H

#include <QDialog>
#include <QStringList>

namespace Ui {
class detailsInfoDialog;
}

class detailsInfoDialog : public QDialog
{
    Q_OBJECT

public:
    explicit detailsInfoDialog(QWidget *parent = nullptr);
    void setDetailText(QString);
    void setDetailText(QStringList);
    void setText(QString);
    ~detailsInfoDialog();

private:
    Ui::detailsInfoDialog *ui;
};

#endif // DETAILSINFODIALOG_H
