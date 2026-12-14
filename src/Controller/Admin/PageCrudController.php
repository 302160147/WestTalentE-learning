<?php

namespace App\Controller\Admin;

use App\Entity\Lesson;
use App\Entity\Page;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\ImageField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextareaField;

class PageCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return Page::class;
    }

    public function configureFields(string $pageName): iterable
    {
        yield IdField::new('id')
            ->onlyOnIndex();

        yield TextField::new('title')
            ->setLabel('Titel')
            ->setHelp('De titel voor de nieuwe pagina. ');

        yield TextField::new('info')
            ->setLabel('Paragraaf.')
            ->setHelp('Hier plaats je de paragraaf. Als voorbeeld 1.1 of paragraaf 1 ');

        yield TextareaField::new('content')
            ->setLabel('Inhoud')
            ->setHelp('Hier plaats je de inhoud van de pagina. Dat is voornamelijk de theorie die bij een paragraaf hoort.');

        yield ImageField::new('img')->setUploadDir('assets/images')
            ->setLabel('foto')
            ->setBasePath('/images/')
            ->setHelp('Hier kan je een foto uploaden voor als de paragraaf een foto bevat.');


        yield AssociationField::new('lesson')
            ->autocomplete(callback: static fn (Lesson $lesson): string => sprintf('%s', $lesson->getName()))
            ->setHelp('De les waarvoor de nieuwe pagina is.');
    }
}
