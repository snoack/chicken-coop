# Chicken Coop Parts List

* [Reed Switch / Endstop sensor](https://www.amazon.com/dp/B0735BP1K4)
* [DS18B20 waterproof assembly and 4.7KOhm resistor](https://www.amazon.com/dp/B0C8J77NJR)
* [30-pin ESP32-WROOM dev board](https://www.amazon.com/dp/B0B18JQF16) 
* [ElectroCookie breadboard PCB](https://www.amazon.com/dp/B07ZV8FWM4)
* [L298N](https://www.amazon.com/dp/B099K8DWVV)
* [DC motor](https://www.amazon.com/dp/B07K9KPDNV)
* [Motor mounting bracket](https://www.amazon.com/dp/B00TK0X03U)
* [Pulley](https://www.amazon.com/dp/B07C4YJK42) (or 3D print [spool.3mf](./models/spool.3mf))
* [headers to seat ESP32](https://www.amazon.com/dp/B09MYKVY3F)
* [Buck conerter](https://www.amazon.com/dp/B07KFVWYNW) (Any that can do 12V -> 5V will work)
* [Junction box](https://www.amazon.com/dp/B08MYVR79C)
* [DC barrel jack](https://www.amazon.com/dp/B0BW8N7XZ7)
* [Standoffs](https://www.amazon.com/dp/B0C7QNZPTS)
* [Waterproof 3pin connectors](https://www.amazon.com/dp/B0B615GJJ4)
* [Waterproof 4pin connectors](https://www.amazon.com/dp/B0B61VKRKR)
* [Push buttons](https://www.amazon.com/dp/B07VFRQWZC) (Any 2-wire push button will work. ESPHome config asusmes NO, if using NC switch remove `inverted: true`.)
* [Screw terminals](https://www.amazon.com/dp/B0D29QD1WB)
* 3× LJC18A3-B-Z/BX capacitive proximity sensor (M18, NPN NO, 6-36 V) (TODO: add shopping link) — feed level low/mid/top, mounted through the hopper wall
* 3× 2N7000 N-channel MOSFET (TO-92) — one per feed sensor; pick parts with a gate threshold of 2.3 V or less
* Resistors for the feed sensor harness, 1% metal film: 3× 1 kOhm, 10 kOhm, 22 kOhm, 47 kOhm, 27 kOhm, plus optionally 3× 24.9 kOhm gate resistors
* 10 kOhm resistor (pull-down on GPIO34, on the PCB)
* TL-136 water level transmitter (TODO: add shopping link) — 4-20mA submersible level transmitter; pairs with a 47 Ohm shunt resistor read via ADC
* [Thermostat wire](https://www.amazon.com/dp/B0BR66GBRK) (length depending on your chicken coop setup, there will be 2-wire, 3-wire and 4-wire runs, get all 3 variants or run all 4-wire cable and have unused wires)
* [Adhesive-lined shrink tubing](https://www.amazon.com/dp/B0CT8GTQB2)
* [Dupont connectors](https://www.amazon.com/dp/B07BDJ63CP) + [Crimper](https://www.amazon.com/dp/B08BZ8TQTX) (only needed for the control pins on th L298N. Alternatively, you could unsolder the header and solder wire directly to the board.)
* [Cable glands](https://www.ebay.com/itm/364355367807)

