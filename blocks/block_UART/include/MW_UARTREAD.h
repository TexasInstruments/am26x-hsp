#ifndef UART_MWREAD_H_
#define UART_MWREAD_H_

#include <stdbool.h>
#include <drivers/uart.h>
#include <drivers/uart/v0/lld/dma/uart_dma.h>
#include <drivers/uart/v0/lld/dma/edma/uart_dma_edma.h>
#include <drivers/uart/v0/lld/uart_lld.h>
#include <drivers/edma.h>
#include <drivers/soc.h>
#include <kernel/dpl/CycleCounterP.h>
#include <kernel/dpl/ClockP.h>
#include "MW_target_hardware_resources.h"
#include "rtwtypes.h"


#define CONFIG_UART_NUM_LLD_INSTANCES (1U)
#define CONFIG_UART_NUM_DMA_LLD_INSTANCES (0U)

typedef struct
{
    uint32_T baudRate;
    uint32_T dataLength;
    uint32_T stopBits;
    uint32_T parityType;
    uint32_T transferMode;
    uint32_T intrNum;
    uint8_T  intrPriority;
    uint32_T operMode;
    uint32_T rxTrigLvl;
    uint32_T txTrigLvl;
    uint32_T readReturnMode;
    uint32_T baseaddr;
}UARTReadSetupStruct;


extern UARTLLD_Object gUartObject[CONFIG_UART_NUM_LLD_INSTANCES];
extern UARTLLD_Handle gUartHandleLld[CONFIG_UART_NUM_LLD_INSTANCES];
extern UARTLLD_InitObject gUartInitObject[CONFIG_UART_NUM_LLD_INSTANCES];
extern UART_EdmaChConfig gUartDmaChCfg[CONFIG_UART_NUM_LLD_INSTANCES];


extern void uart_read_setup(UARTReadSetupStruct *ptr);
extern void uart_read_step( const void *dataOutput, uint32_T outputLength,  uint8_T dataType);
extern void uart_read_release();

#endif