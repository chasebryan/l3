--  SPDX-License-Identifier: GPL-2.0-only

with Ada.Strings.Bounded;

package L3.Names is
   Invalid_Name : exception;

   package Bounded is
     new Ada.Strings.Bounded.Generic_Bounded_Length (L3.Max_Name_Length);

   subtype Name is Bounded.Bounded_String;

   function Parse (Raw : String) return Name;
   function Image (Value : Name) return String is (Bounded.To_String (Value));
end L3.Names;
