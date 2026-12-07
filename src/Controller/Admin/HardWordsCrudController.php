<?php

namespace App\Controller\Admin;

use App\Entity\AnswerOption;
use App\Entity\Assignment;
use App\Entity\Chapter;
use App\Entity\HardWords;
use App\Entity\Lesson;
use App\Entity\User;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\DateField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextEditorField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\CollectionField;

class HardWordsCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return HardWords::class;
    }

    public function configureFields(string $pageName): iterable
    {
        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextField::new('name')
            ->setLabel('Naam');

        yield TextField::new('description')
            ->setLabel('Betekenis');

        yield AssociationField::new('chapter')->autocomplete(
            callback: static fn (chapter $chapter): string => sprintf('%s', $chapter->getName()),
        );
    }
}
