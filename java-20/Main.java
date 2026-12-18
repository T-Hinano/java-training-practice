package org.example;

import java.util.List;
import java.util.ArrayList;

public class Main {
  public static void main(String[] args) {
    List<Animal> animals = new ArrayList<>();
    animals.add(new Dog());
    animals.add(new Cat());
    animals.add(new Bird());

    for (Animal animal : animals) {
      animal.makeSound();
    }
  }
}