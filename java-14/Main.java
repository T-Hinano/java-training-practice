package org.example;

import java.util.InputMismatchException;
import java.util.Scanner;

public class Main {
  public static void main(String[] args) {
    Scanner sc = new Scanner(System.in);
    try {
      System.out.print("名前を入力してください: ");
      String name = sc.nextLine();

      if (name.isEmpty()){
        throw new IllegalArgumentException("名前を空白で入力することはできません。");
      }

      System.out.print("年齢を入力してください: ");
      int age = sc.nextInt();

      if (age < 0){
        throw new IllegalArgumentException("年齢を０未満で入力することはできません。");
      }

      User user = new User(name, age);
      user.introduce();
    } catch (IllegalArgumentException e) {
      System.err.println("エラー: " + e.getMessage());
    } catch (InputMismatchException e) {
      System.out.println("エラー: 文字ではなく数値を入力してください");
      sc.next();
    }
  }
}
