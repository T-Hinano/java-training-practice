package org.example;

public class User {
  private String name;
  private int age;

  public User(String name, int age) {
    if (name.isEmpty()) {
      throw new IllegalArgumentException("名前を入力してください");
    }

    if (age < 0) {
      throw new IllegalArgumentException("年齢は0以上である必要があります");
    }

    this.name = name;
    this.age = age;
  }

  public void introduce() {
    System.out.println("私は " + name + " です。" + age + " 歳です。");
  }
}