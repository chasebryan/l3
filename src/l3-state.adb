--  SPDX-License-Identifier: GPL-2.0-only

with Ada.Directories;
with Ada.Environment_Variables;
with Ada.Text_IO;

package body L3.State is
   package Dirs renames Ada.Directories;
   package Env renames Ada.Environment_Variables;
   package IO renames Ada.Text_IO;

   Directory_Filter : constant Dirs.Filter_Type :=
     [Dirs.Ordinary_File => False,
      Dirs.Directory     => True,
      Dirs.Special_File  => False];

   File_Filter : constant Dirs.Filter_Type :=
     [Dirs.Ordinary_File => True,
      Dirs.Directory     => False,
      Dirs.Special_File  => False];

   function Join (Left : String; Right : String) return String is
   begin
      if Left'Length = 0 then
         return Right;
      elsif Left (Left'Last) = '/' then
         return Left & Right;
      else
         return Left & "/" & Right;
      end if;
   end Join;

   function State_Root return String is
      Variable : constant String := "L3_STATE_DIR";
   begin
      if Env.Exists (Variable) and then Env.Value (Variable)'Length > 0 then
         return Env.Value (Variable);
      end if;

      return ".l3-state";
   end State_Root;

   function Systems_Root return String is
   begin
      return Join (State_Root, "systems");
   end Systems_Root;

   function System_Path (System : L3.Names.Name) return String is
   begin
      return Join (Systems_Root, L3.Names.Image (System));
   end System_Path;

   function Objects_Path (System : L3.Names.Name) return String is
   begin
      return Join (System_Path (System), "objects");
   end Objects_Path;

   function Object_Path
     (System : L3.Names.Name;
      Object : L3.Names.Name) return String
   is
   begin
      return Join (Objects_Path (System), L3.Names.Image (Object));
   end Object_Path;

   procedure Ensure_Storage is
   begin
      if not Dirs.Exists (State_Root) then
         Dirs.Create_Path (State_Root);
      end if;

      if not Dirs.Exists (Systems_Root) then
         Dirs.Create_Path (Systems_Root);
      end if;
   end Ensure_Storage;

   function System_Count return Natural is
      Search : Dirs.Search_Type;
      Dir_Entry : Dirs.Directory_Entry_Type;
      Count : Natural := 0;
   begin
      Ensure_Storage;
      Dirs.Start_Search
        (Search    => Search,
         Directory => Systems_Root,
         Pattern   => "*",
         Filter    => Directory_Filter);

      while Dirs.More_Entries (Search) loop
         Dirs.Get_Next_Entry (Search, Dir_Entry);
         Count := Count + 1;
      end loop;

      Dirs.End_Search (Search);
      return Count;
   end System_Count;

   procedure Require_System (System : L3.Names.Name) is
   begin
      if not Dirs.Exists (System_Path (System)) then
         raise Error;
      end if;
   end Require_System;

   procedure Create_System (System : L3.Names.Name) is
      Path : constant String := System_Path (System);
      File : IO.File_Type;
   begin
      Ensure_Storage;

      if Dirs.Exists (Path) then
         raise Error;
      end if;

      if System_Count >= L3.Max_Systems then
         raise Error;
      end if;

      Dirs.Create_Path (Path);
      Dirs.Create_Path (Objects_Path (System));
      IO.Create (File, IO.Out_File, Join (Path, "manifest"));
      IO.Put_Line (File, "name=" & L3.Names.Image (System));
      IO.Put_Line (File, "authority=operator-explicit");
      IO.Put_Line (File, "execution=disabled");
      IO.Close (File);
   end Create_System;

   procedure Destroy_System (System : L3.Names.Name) is
      Path : constant String := System_Path (System);
   begin
      Require_System (System);
      Dirs.Delete_Tree (Path);
   end Destroy_System;

   procedure Put_Object
     (System  : L3.Names.Name;
      Object  : L3.Names.Name;
      Content : String)
   is
      File : IO.File_Type;
   begin
      Require_System (System);

      if Content'Length > L3.Max_Object_Bytes then
         raise Error;
      end if;

      IO.Create (File, IO.Out_File, Object_Path (System, Object));
      IO.Put_Line (File, Content);
      IO.Close (File);
   end Put_Object;

   procedure Print_Object
     (System : L3.Names.Name;
      Object : L3.Names.Name)
   is
      File : IO.File_Type;
   begin
      Require_System (System);

      if not Dirs.Exists (Object_Path (System, Object)) then
         raise Error;
      end if;

      IO.Open (File, IO.In_File, Object_Path (System, Object));
      while not IO.End_Of_File (File) loop
         IO.Put_Line (IO.Get_Line (File));
      end loop;
      IO.Close (File);
   end Print_Object;

   procedure List_Systems is
      Search : Dirs.Search_Type;
      Dir_Entry : Dirs.Directory_Entry_Type;
      Found  : Boolean := False;
   begin
      Ensure_Storage;
      Dirs.Start_Search
        (Search    => Search,
         Directory => Systems_Root,
         Pattern   => "*",
         Filter    => Directory_Filter);

      while Dirs.More_Entries (Search) loop
         Dirs.Get_Next_Entry (Search, Dir_Entry);
         IO.Put_Line (Dirs.Simple_Name (Dir_Entry));
         Found := True;
      end loop;

      Dirs.End_Search (Search);

      if not Found then
         IO.Put_Line ("(none)");
      end if;
   end List_Systems;

   procedure List_Objects (System : L3.Names.Name) is
      Search : Dirs.Search_Type;
      Dir_Entry : Dirs.Directory_Entry_Type;
      Found  : Boolean := False;
   begin
      Require_System (System);
      Dirs.Start_Search
        (Search    => Search,
         Directory => Objects_Path (System),
         Pattern   => "*",
         Filter    => File_Filter);

      while Dirs.More_Entries (Search) loop
         Dirs.Get_Next_Entry (Search, Dir_Entry);
         IO.Put_Line (Dirs.Simple_Name (Dir_Entry));
         Found := True;
      end loop;

      Dirs.End_Search (Search);

      if not Found then
         IO.Put_Line ("(none)");
      end if;
   end List_Objects;
end L3.State;
