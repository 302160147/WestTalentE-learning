<?php

namespace App\Entity;

use App\Repository\ChapterRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: ChapterRepository::class)]
class Chapter
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 255)]
    private ?string $name = null;

    #[ORM\ManyToOne(inversedBy: 'chapters')]
    private ?Module $module = null;

    /**
     * @var Collection<int, Lesson>
     */
    #[ORM\OneToMany(targetEntity: Lesson::class, mappedBy: 'chapter')]
    private Collection $lesson;

    /**
     * @var Collection<int, HardWords>
     */
    #[ORM\OneToMany(targetEntity: HardWords::class, mappedBy: 'chapter')]
    private Collection $hardWords;

    public function __construct()
    {
        $this->lesson = new ArrayCollection();
        $this->hardWords = new ArrayCollection();
    }

    public function __toString(): string
    {
        return $this->name;
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getName(): ?string
    {
        return $this->name;
    }

    public function setName(string $name): static
    {
        $this->name = $name;

        return $this;
    }

    public function getModule(): ?Module
    {
        return $this->module;
    }

    public function setModule(?Module $module): static
    {
        $this->module = $module;

        return $this;
    }

    /**
     * @return Collection<int, Lesson>
     */
    public function getLesson(): Collection
    {
        return $this->lesson;
    }

    public function addLesson(Lesson $lesson): static
    {
        if (!$this->lesson->contains($lesson)) {
            $this->lesson->add($lesson);
            $lesson->setChapter($this);
        }

        return $this;
    }

    public function removeLesson(Lesson $lesson): static
    {
        if ($this->lesson->removeElement($lesson)) {
            // set the owning side to null (unless already changed)
            if ($lesson->getChapter() === $this) {
                $lesson->setChapter(null);
            }
        }

        return $this;
    }

    /**
     * @return Collection<int, HardWords>
     */
    public function getHardWords(): Collection
    {
        return $this->hardWords;
    }

    public function addHardWord(HardWords $hardWord): static
    {
        if (!$this->hardWords->contains($hardWord)) {
            $this->hardWords->add($hardWord);
            $hardWord->setChapter($this);
        }

        return $this;
    }

    public function removeHardWord(HardWords $hardWord): static
    {
        if ($this->hardWords->removeElement($hardWord)) {
            // set the owning side to null (unless already changed)
            if ($hardWord->getChapter() === $this) {
                $hardWord->setChapter(null);
            }
        }

        return $this;
    }
}
