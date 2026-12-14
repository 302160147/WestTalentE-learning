<?php

namespace App\Controller\Admin;

use App\Entity\Chapter;
use App\Entity\Module;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextareaField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextEditorField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;

class ChapterCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Chapter::class;
    }

    public function configureFields(string $pageName): iterable{

        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextField::new('name')
            ->setLabel('Naam')
            ->setHelp('Het nieuwe hoofdstuk.');

        yield AssociationField::new('module')->autocomplete(
            callback: static fn (module $module): string => sprintf('%s', $module->getName()))
            ->setHelp('Het thema dat bij deze nieuwe hoofdstuk hoort. ');
    }
}
