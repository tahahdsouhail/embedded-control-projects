# Embedded control and digital logic

Two projects from my automation work show how control decisions reach hardware through **timed PWM commands** and **clocked state transitions**.

## Six-channel servo sequencing

![Original schematic with six servo channels and an I2C-connected PWM controller](figures/servo-circuit.png)

The [Arduino sketch](arduino/sketch_feb8a/sketch_feb8a.ino) configures one PCA9685 over I²C, initialises six servo channels and moves them in sequence. The loop pauses ten seconds between cycles. The sketch uses Wire and the Adafruit PWM Servo Driver library.

The schematic records the original circuit design. Check the driver’s pulse-count units, power supply and each servo’s travel limits before adapting the sketch to hardware.

The [AVM Electronics project](https://github.com/tahahdsouhail/vending-machine-electronics) places this servo test alongside my two circuit drawings for shelf selection and inventory sensing.

## Two-door state machine

The [Verilog module](verilog/SAS.v) models each door with closed, opening, open and closing states. Inputs include the request, access code and end-of-travel indications. Indicators blink while a door moves.

[Clock divider](verilog/clock_divider.v) · [Original testbench](verilog/tb_SAS.v)

For simulation, compile the three Verilog files with **tb_SAS** as the top module. The testbench specifies a VCD waveform dump. A useful design review case is simultaneous valid requests. Both state machines can observe the other door as closed on the same clock edge. This teaching model requires further arbitration before any physical interlock use.

---

[Taha Souhail Haddaoui](https://github.com/tahahdsouhail) · [Research portfolio](https://tahahdsouhail.github.io/research/#embedded) · [Academic CV](https://tahahdsouhail.github.io/research/Haddaoui_Research_CV.pdf)
