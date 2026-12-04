<?php

declare(strict_types=1);

namespace App\Migrations;

use Doctrine\DBAL\Schema\Schema;
use Doctrine\Migrations\AbstractMigration;

/**
 * Auto-generated Migration: Please modify to your needs!
 */
final class Version20261202081420 extends AbstractMigration
{
    public function getDescription(): string
    {
        return '';
    }

    public function up(Schema $schema): void
    {
        // this up() migration is auto-generated, please modify it to your needs
        $this->addSql('CREATE TABLE chapter (id INT AUTO_INCREMENT NOT NULL, name VARCHAR(255) NOT NULL, module_id INT DEFAULT NULL, INDEX IDX_F981B52EAFC2B591 (module_id), PRIMARY KEY (id)) DEFAULT CHARACTER SET utf8mb4');
        $this->addSql('CREATE TABLE hard_words (id INT AUTO_INCREMENT NOT NULL, name VARCHAR(255) NOT NULL, description VARCHAR(255) NOT NULL, chapter_id INT DEFAULT NULL, INDEX IDX_B1A914BD579F4768 (chapter_id), PRIMARY KEY (id)) DEFAULT CHARACTER SET utf8mb4');
        $this->addSql('ALTER TABLE chapter ADD CONSTRAINT FK_F981B52EAFC2B591 FOREIGN KEY (module_id) REFERENCES module (id)');
        $this->addSql('ALTER TABLE hard_words ADD CONSTRAINT FK_B1A914BD579F4768 FOREIGN KEY (chapter_id) REFERENCES chapter (id)');
        $this->addSql('ALTER TABLE answer_option CHANGE is_correct is_correct VARCHAR(255) DEFAULT NULL');
        $this->addSql('ALTER TABLE lesson ADD chapter_id INT DEFAULT NULL');
        $this->addSql('ALTER TABLE lesson ADD CONSTRAINT FK_F87474F3579F4768 FOREIGN KEY (chapter_id) REFERENCES chapter (id)');
        $this->addSql('CREATE INDEX IDX_F87474F3579F4768 ON lesson (chapter_id)');
        $this->addSql('ALTER TABLE submission CHANGE is_correct is_correct VARCHAR(255) DEFAULT NULL');
    }

    public function down(Schema $schema): void
    {
        // this down() migration is auto-generated, please modify it to your needs
        $this->addSql('ALTER TABLE chapter DROP FOREIGN KEY FK_F981B52EAFC2B591');
        $this->addSql('ALTER TABLE hard_words DROP FOREIGN KEY FK_B1A914BD579F4768');
        $this->addSql('DROP TABLE chapter');
        $this->addSql('DROP TABLE hard_words');
        $this->addSql('ALTER TABLE answer_option CHANGE is_correct is_correct INT DEFAULT NULL');
        $this->addSql('ALTER TABLE lesson DROP FOREIGN KEY FK_F87474F3579F4768');
        $this->addSql('DROP INDEX IDX_F87474F3579F4768 ON lesson');
        $this->addSql('ALTER TABLE lesson DROP chapter_id');
        $this->addSql('ALTER TABLE submission CHANGE is_correct is_correct INT DEFAULT NULL');
    }
}
