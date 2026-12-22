with RP.Device;
with HAL; use HAL;

package body Util is

   procedure Print (Message : String) is
      To_Send : constant String := Message & ASCII.CR & ASCII.LF;
      Len     : UInt32 := UInt32 (To_Send'Length);
   begin
      if USB_Serial.List_Ctrl_State.DTE_Is_Present then
         USB_Serial.Write (RP.Device.UDC, To_Send, Len);
      end if;
      USB_Stack.Poll;
      delay 0.01;
   end Print;

end Util;
