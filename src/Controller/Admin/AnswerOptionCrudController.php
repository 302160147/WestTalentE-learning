<?php

namespace App\Controller\Admin;

use App\Entity\AnswerOption;
use App\Entity\Assignment;
use App\Entity\User;
use App\Repository\UserRepository;
use Doctrine\ORM\EntityManagerInterface;
use EasyCorp\Bundle\EasyAdminBundle\Attribute\AdminRoute;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;
use EasyCorp\Bundle\EasyAdminBundle\Context\AdminContext;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractCrudController;
use EasyCorp\Bundle\EasyAdminBundle\Dto\BatchActionDto;
use EasyCorp\Bundle\EasyAdminBundle\Field\AssociationField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IdField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextareaField;
use EasyCorp\Bundle\EasyAdminBundle\Field\TextField;
use EasyCorp\Bundle\EasyAdminBundle\Field\IntegerField;
use EasyCorp\Bundle\EasyAdminBundle\Field\ArrayField;
use EasyCorp\Bundle\EasyAdminBundle\Router\AdminUrlGenerator;
use Novora\EasyAdminBulkEditBundle\BulkEditAction;
use Novora\EasyAdminBulkEditBundle\BulkEditField;
use Novora\EasyAdminBulkEditBundle\Workflow\BulkEditWorkflow;
use Symfony\Component\Form\Extension\Core\Type\ChoiceType;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;

class AnswerOptionCrudController extends AbstractCrudController
{
    public static function getEntityFqcn(): string
    {
        return AnswerOption::class;
    }

    public function configureActions(Actions $actions): Actions
    {
        $actions->addBatchAction(
            BulkEditAction::new('bulkEdit', 'Bulk edit')
        );


        return parent::configureActions($actions);
    }
    public function configureFields(string $pageName, ): iterable{

        yield IdField::new('id')
            ->onlyOnIndex();


            if ($pageName === Crud::PAGE_NEW) {
                yield ArrayField::new('bulkOptionTexts', 'optionText')
                    ->setLabel('De opties voor deze vraag.')
                ->hideOnIndex()
                    ->setHelp('Hier plaats je de opties voor een vraag.  Dit is voor de meerkeuze vragen en de juist/onjuist vragen.');
            } else {
                yield TextField::new('optionText')
                    ->setLabel('Meerkeuze of juist/onjuist vraag opties');
            }

        yield TextareaField::new('isCorrect')
            ->setLabel('Wat is het goede antwoord')
            ->onlyOnIndex();

        yield AssociationField::new('assignment')
            ->autocomplete(callback: static fn (assignment $assignment): string => sprintf('%s', $assignment->getQuestion()),)
            ->setRequired(true)
            ->setHelp('Dit is de vraag waarvoor de opties zijn.');
    }

    public function persistEntity(EntityManagerInterface $entityManager, $entity): void
    {

        if (!$entity instanceof AnswerOption) {
            return;
        }

        $assignment = $entity->getAssignment();

        if ($assignment && method_exists($assignment, 'removeAnswerOption')) {
            $assignment->removeAnswerOption($entity);
        }

        $entityManager->detach($entity);

        foreach ($entity->bulkOptionTexts as $text) {
            if (trim((string) $text) === '') {
                continue;
            }

            $option = new AnswerOption();
            $option->setAssignment($entity->getAssignment());
            $option->setOptionText((string) $text);

            $entityManager->persist($option);
        }
        $entityManager->flush();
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
        UserRepository $userRepository,
    ): Response {
        $this->denyAccessUnlessGranted('ROLE_ADMIN');

        return $workflow->confirm(

            $request,
            $context->getEntity()->getFqcn(),
            [
                'isCorrect' => [
                    'type' => ChoiceType::class,
                    'options' => [
                        'choices' => [
                            'Dit is het goede antwoord' => '1',
                            'Dit is het foute antwoord' => '0',
                        ],
                    ],
                ],
            ],
            [
                'isCorrect' => new BulkEditField(
                    'isCorrect',
                    static function (AnswerOption $answerOption, string $isCorrect): void {
                        $answerOption->setIsCorrect($isCorrect);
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

