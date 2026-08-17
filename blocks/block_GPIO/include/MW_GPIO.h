#include <drivers/gpio.h>
#include "rtwtypes.h"

void util_iomux_config_for_gpio(uint32_T gpioNum);

void MW_GPIO_set_dir_output(uint8_T pin);
void MW_GPIO_high(uint8_T pin);
void MW_GPIO_low(uint8_T pin);
