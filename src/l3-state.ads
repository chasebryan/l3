--  SPDX-License-Identifier: GPL-2.0-only

with L3.Names;

package L3.State is
   Error : exception;

   function State_Root return String;

   procedure Create_System (System : L3.Names.Name);
   procedure Destroy_System (System : L3.Names.Name);
   procedure Put_Object
     (System  : L3.Names.Name;
      Object  : L3.Names.Name;
      Content : String);
   procedure Print_Object
     (System : L3.Names.Name;
      Object : L3.Names.Name);
   procedure List_Systems;
   procedure List_Objects (System : L3.Names.Name);
end L3.State;
