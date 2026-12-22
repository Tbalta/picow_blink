with RP.Device;

with CYW43;
with USB.Device;
with USB;
with Logger;
with RP.Flash;
with Util;
with Cyw43_Config;

procedure Picow_Blink is
   Max_Packet_Size : constant := 64;

   use type USB.Device.Init_Result;
   Status : USB.Device.Init_Result;
begin

   if Cyw43_Config.Enable_Logs then
      if not Util.USB_Stack.Register_Class (Util.USB_Serial'Unchecked_Access)
      then
         raise Program_Error with "Failed to register USB Serial device class";
      end if;

      Status :=
        Util.USB_Stack.Initialize
          (Controller      => RP.Device.UDC'Access,
           Manufacturer    => USB.To_USB_String ("Raspberry Pi"),
           Product         => USB.To_USB_String ("Ada Echo Test"),
           Serial_Number   => USB.To_USB_String ("42"),
           Max_Packet_Size => Max_Packet_Size);

      if Status /= USB.Device.Ok then
         raise Program_Error
           with "USB stack initialization failed: " & Status'Image;
      end if;

      Util.USB_Stack.Start;
      Logger.Set_Printer (Util.Print'Access);
   end if;

   CYW43.Init;
   loop
      if Cyw43_Config.Enable_Logs then
         Util.USB_Stack.Poll;
      end if;
      CYW43.Set_GPIO (0, 1);
      delay 0.25;
      CYW43.Set_GPIO (0, 0);
      delay 0.25;
   end loop;
end Picow_Blink;
