package org.example;
import java.util.Scanner;

//TIP コードを<b>実行</b>するには、<shortcut actionId="Run"/> を押すか
// ガターの <icon src="AllIcons.Actions.Execute"/> アイコンをクリックします。
public class Main {
  public static void main(String[] args) {
    Scanner sc = new Scanner(System.in);
    System.out.print("開始値を入力してください: ");
    int start = sc.nextInt();
    System.out.print("終了値を入力してください: ");
    int end = sc.nextInt();

    int count = start;
    while (count <= end){
      boolean flag = false;
      if (count % 3 == 0){
        System.out.print("Fizz");
        flag = true;
      }
      if (count % 5 == 0){
        System.out.print("Buzz");
        flag = true;
      }

      if (!flag) {
        System.out.println(count);
      } else {
        System.out.println();
      }
      count++;
    }
  }
}