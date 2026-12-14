<?php

namespace App\Controller\Teacher;

use EasyCorp\Bundle\EasyAdminBundle\Attribute\AdminDashboard;
use EasyCorp\Bundle\EasyAdminBundle\Config\Dashboard;
use EasyCorp\Bundle\EasyAdminBundle\Config\MenuItem;
use EasyCorp\Bundle\EasyAdminBundle\Controller\AbstractDashboardController;
use Symfony\Component\HttpFoundation\Response;
use EasyCorp\Bundle\EasyAdminBundle\Config\Crud;
use EasyCorp\Bundle\EasyAdminBundle\Config\Action;
use EasyCorp\Bundle\EasyAdminBundle\Config\Actions;

#[AdminDashboard(routePath: '/Teacher', routeName: 'teacher')]
class TeacherDashboardController extends AbstractDashboardController
{
    public function index(): Response
    {
        return $this->render('teacher/teacherhome.html.twig');

        // Option 1. You can make your dashboard redirect to some common page of your backend
        //
        // return $this->redirectToRoute('admin_user_index');

        // Option 2. You can make your dashboard redirect to different pages depending on the user
        //
        // if ('jane' === $this->getUser()->getUsername()) {
        //     return $this->redirectToRoute('...');
        // }

        // Option 3. You can render some custom template to display a proper dashboard with widgets, etc.
        // (tip: it's easier if your template extends from @EasyAdmin/page/content.html.twig)
        //
        // return $this->render('some/path/my-dashboard.html.twig');
    }

    public function configureDashboard(): Dashboard
    {
        return Dashboard::new()
            ->setTitle('West Talent E-Learning');
    }

    public function configureMenuItems(): iterable
    {
        yield MenuItem::linkToDashboard('Dashboard', 'fa fa-home');
        yield MenuItem::linkTo(TChapterCrudController::class, 'Hoofdstuk', 'fas fa-file');
        yield MenuItem::linkTo(TLessonCrudController::class, 'Lessen', 'fa fa-book');
        yield MenuItem::linkTo(TAssignmentCrudController::class, 'Opdrachten', 'fa fa-tags');
        yield MenuItem::linkTo(TAnswerOptionCrudController::class, 'Vragen', 'fa fa-tasks');
        yield MenuItem::linkTo(TPageCrudController::class, 'pagina', 'fa fa-folder-open');
        yield MenuItem::linkTo(THardWordsCrudController::class, 'Moeilijke woorden', 'fas fa-comment-alt');
        yield MenuItem::linkTo(TSubmissionCrudController::class, 'Feedback', 'fa fa-check');
        yield MenuItem::linkTo(TUserCrudController::class, 'Gebruikers', 'fa fa-users');
    }
    public function configureActions(): Actions
    {
        return parent::configureActions()
            ->add(Crud::PAGE_INDEX, Action::DETAIL);
    }
}
