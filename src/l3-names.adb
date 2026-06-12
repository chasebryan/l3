--  SPDX-License-Identifier: GPL-2.0-only

with Ada.Characters.Handling;

package body L3.Names is
   function Allowed (C : Character) return Boolean is
      use Ada.Characters.Handling;
   begin
      return Is_Alphanumeric (C) or else C = '-' or else C = '_' or else C = '.';
   end Allowed;

   function Parse (Raw : String) return Name is
   begin
      if Raw'Length = 0
        or else Raw'Length > L3.Max_Name_Length
        or else Raw = "."
        or else Raw = ".."
      then
         raise Invalid_Name;
      end if;

      for C of Raw loop
         if not Allowed (C) then
            raise Invalid_Name;
         end if;
      end loop;

      return Bounded.To_Bounded_String (Raw);
   end Parse;
end L3.Names;
