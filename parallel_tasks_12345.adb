with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure parallel_tasks_12345 is

   -- 定义任务类型
   task type Printer_Task;
   
   -- 任务对象数组
   type Task_Array is array (1..5) of Printer_Task;
   Tasks : Task_Array;

   -- 定义任务类型
   task body Printer_Task is
      Id : Integer := Printer_Task'Identity;
      subtype Rand_Range is Integer range 1..10;
      package Rand_Inst is new Ada.Numerics.Discrete_Random(Rand_Range);
      Gen : Rand_Inst.Generator;
   begin
      Rand_Inst.Reset(Gen);
      for I in 1..3 loop
         delay Duration(Rand_Inst.Random(Gen) * 0.1);  -- 随机延迟
         Put_Line("Task " & Integer'Image(Id) & " - Message " & Integer'Image(I));
      end loop;
   end Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   for T of Tasks loop
      null; -- 任务在声明时自动启动
   end loop;
   
   Put_Line("All tasks completed.");
end parallel_tasks_12345;