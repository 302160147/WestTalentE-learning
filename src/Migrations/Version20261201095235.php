<?php

declare(strict_types=1);

namespace App\Migrations;

use Doctrine\DBAL\Schema\Schema;
use Doctrine\Migrations\AbstractMigration;

/**
 * Auto-generated Migration: Please modify to your needs!
 */
final class Version20261201095235 extends AbstractMigration
{
    public function getDescription(): string
    {
        return '';
    }

    public function up(Schema $schema): void
    {
        // this up() migration is auto-generated, please modify it to your needs
        $this->addSql('ALTER TABLE hard_words ADD chapter_id INT DEFAULT NULL');
        $this->addSql('ALTER TABLE hard_words ADD CONSTRAINT FK_B1A914BD579F4768 FOREIGN KEY (chapter_id) REFERENCES chapter (id)');
        $this->addSql('CREATE INDEX IDX_B1A914BD579F4768 ON hard_words (chapter_id)');
    }

    public function down(Schema $schema): void
    {
        // this down() migration is auto-generated, please modify it to your needs
        $this->addSql('ALTER TABLE hard_words DROP FOREIGN KEY FK_B1A914BD579F4768');
        $this->addSql('DROP INDEX IDX_B1A914BD579F4768 ON hard_words');
        $this->addSql('ALTER TABLE hard_words DROP chapter_id');
    }
}
