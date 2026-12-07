<?php

namespace App\Controller\Admin;

use App\Entity\AnswerOption;
use App\Entity\Assignment;
use App\Entity\Chapter;
use App\Entity\HardWords;
use App\Entity\Lesson;
use App\Entity\User;
use App\Repository\NiveauRepository;
use App\Repository\ChapterRepository;
use EasyCorp\Bundle\EasyAdminBundle\Attribute\AdminRoute;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;
use EasyCorp\Bundle\EasyAdminBundle\Context\AdminContext;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Dto\BatchActionDto;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\DateField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextEditorField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\CollectionField;
use EasyCorp\Bundle\EasyAdminBundle\Router\AdminUrlGenerator;
use JorisDugue\EasyAdminExtraBundle\Attribute\AdminImport;
use JorisDugue\EasyAdminExtraBundle\Field\TextImportField;
use JorisDugue\EasyAdminExtraBundle\Field\ChoiceImportField;
use Novora\EasyAdminBulkEditBundle\BulkEditAction;
use Novora\EasyAdminBulkEditBundle\BulkEditField;
use Novora\EasyAdminBulkEditBundle\Workflow\BulkEditWorkflow;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\RequestStack;
use JorisDugue\EasyAdminExtraBundle\Contract\ImportFieldsProviderInterface;
use Symfony\Component\HttpFoundation\Response;


#[AdminImport]
class HardWordsCrudController extends AbstractCrudController implements ImportFieldsProviderInterface
{

    public static function getEntityFqcn(): string
    {
        return HardWords::class;
    }

    public function configureActions(Actions $actions): Actions
    {
        $actions->addBatchAction(
            BulkEditAction::new('bulkEdit', 'Bulk edit')
        );


        return parent::configureActions($actions);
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

    public static function getImportFields(?string $importSet = null): array
    {
        return [
            TextImportField::new('name'),
            TextImportField::new('description'),
            ChoiceImportField::new('chapter', 'chapter'),
        ];
    }

    #[AdminRoute('/bulk-edit', name: 'bulk_edit', options: ['methods' => ['POST']])]
    public function bulkEdit(
        AdminContext $context,
        BatchActionDto $batchActionDto,
        BulkEditWorkflow $workflow,
        AdminUrlGenerator $urls,
    ): Response {
        $this->denyAccessUnlessGranted('ROLE_ADMIN');

        return $workflow->start(
            $batchActionDto,
            $context->getEntity()->getFqcn(),
            $urls->setController(self::class)
                ->setAction('bulkEditConfirm')
                ->generateUrl(),
        );
    }

    #[AdminRoute('/bulk-edit-confirm', name: 'bulk_edit_confirm', options: ['methods' => ['GET', 'POST']])]
    public function bulkEditConfirm(
        Request $request,
        AdminContext $context,
        BulkEditWorkflow $workflow,
        AdminUrlGenerator $urls,
        ChapterRepository $chapterRepository
    ): Response {
        $this->denyAccessUnlessGranted('ROLE_ADMIN');

        $chapterChoices = [];
        foreach ($chapterRepository->findAll() as $chapter) {
            $chapterChoices[$chapter->getName()] = $chapter->getId();
        }

        return $workflow->confirm(
            $request,
            $context->getEntity()->getFqcn(),
            [
                'chapter' => [
                    'type' => ChoiceType::class,
                    'options' => [
                        'choices' => $chapterChoices,
                        'required' => false,
                    ],
                ],
            ],
            [
                'chapter' => new BulkEditField(
                    'chapter',
                    static function (HardWords $hardWords, int|string|null $chapterId) use ($chapterRepository): void {
                        $chapter = $chapterId ? $chapterRepository->find($chapterId) : null;
                        $hardWords->setChapter($chapter);
                    },
                ),
            ],


            fn ($user): bool => $this->isGranted('ROLE_ADMIN'),
            $urls->setController(self::class)
                ->setAction(Action::INDEX)
                ->unset('bulk_selection')
                ->generateUrl(),
        );
    }
}
