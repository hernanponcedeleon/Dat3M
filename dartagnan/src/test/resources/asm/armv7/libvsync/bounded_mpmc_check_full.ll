; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_full.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_full.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }
%struct.run_info_t = type { i32, i32, i8, ptr }

@g_val = dso_local global [4 x i32] zeroinitializer, align 4, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 4, !dbg !82
@g_buf = dso_local global [4 x ptr] zeroinitializer, align 4, !dbg !77
@.str = private unnamed_addr constant [24 x i8] c"ret == QUEUE_BOUNDED_OK\00", align 1, !dbg !47
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_full.c\00", align 1, !dbg !54
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !59
@.str.2 = private unnamed_addr constant [22 x i8] c"(dequeued % 10U) == 1\00", align 1, !dbg !65
@.str.3 = private unnamed_addr constant [26 x i8] c"dequeued <= (2 * 10U + 1)\00", align 1, !dbg !70
@.str.4 = private unnamed_addr constant [26 x i8] c"ret == QUEUE_BOUNDED_FULL\00", align 1, !dbg !75
@.str.5 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !100
@.str.6 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !103
@.str.7 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1, !dbg !105
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1, !dbg !110
@.str.8 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !115
@.str.9 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !120

; Function Attrs: noinline nounwind optnone
define dso_local i32 @sched_yield() #0 !dbg !134 {
  ret i32 0, !dbg !138
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !139 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !141, !DIExpression(), !142)
    #dbg_declare(ptr %3, !143, !DIExpression(), !144)
  %7 = load ptr, ptr %2, align 4, !dbg !145
  %8 = ptrtoint ptr %7 to i32, !dbg !146
  store i32 %8, ptr %3, align 4, !dbg !144
    #dbg_declare(ptr %4, !147, !DIExpression(), !156)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !157
    #dbg_declare(ptr %5, !158, !DIExpression(), !160)
  store i32 0, ptr %5, align 4, !dbg !160
  br label %9, !dbg !161

9:                                                ; preds = %31, %1
  %10 = load i32, ptr %5, align 4, !dbg !162
  %11 = icmp ult i32 %10, 2, !dbg !164
  br i1 %11, label %12, label %34, !dbg !165

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !166, !DIExpression(), !168)
  %13 = load i32, ptr %3, align 4, !dbg !169
  %14 = mul i32 %13, 2, !dbg !170
  %15 = load i32, ptr %5, align 4, !dbg !171
  %16 = add i32 %14, %15, !dbg !172
  store i32 %16, ptr %6, align 4, !dbg !168
  %17 = load i32, ptr %3, align 4, !dbg !173
  %18 = mul i32 %17, 10, !dbg !174
  %19 = load i32, ptr %5, align 4, !dbg !175
  %20 = add i32 %18, %19, !dbg !176
  %21 = add i32 %20, 1, !dbg !177
  %22 = load i32, ptr %6, align 4, !dbg !178
  %23 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %22, !dbg !179
  store i32 %21, ptr %23, align 4, !dbg !180
  br label %24, !dbg !181

24:                                               ; preds = %29, %12
  %25 = load i32, ptr %6, align 4, !dbg !182
  %26 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %25, !dbg !183
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !184
  %28 = icmp ne i32 %27, 0, !dbg !185
  br i1 %28, label %29, label %30, !dbg !181

29:                                               ; preds = %24
  call void @xbo_backoff(ptr noundef %4, ptr noundef @xbo_nop, ptr noundef @sched_yield), !dbg !186
  br label %24, !dbg !181, !llvm.loop !188

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4), !dbg !191
  br label %31, !dbg !192

31:                                               ; preds = %30
  %32 = load i32, ptr %5, align 4, !dbg !193
  %33 = add i32 %32, 1, !dbg !193
  store i32 %33, ptr %5, align 4, !dbg !193
  br label %9, !dbg !194, !llvm.loop !195

34:                                               ; preds = %9
  ret ptr null, !dbg !197
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !198 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !202, !DIExpression(), !203)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !204, !DIExpression(), !205)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !206, !DIExpression(), !207)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !208, !DIExpression(), !209)
  ret void, !dbg !210
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !211 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !216, !DIExpression(), !217)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !218, !DIExpression(), !219)
    #dbg_declare(ptr %6, !220, !DIExpression(), !221)
    #dbg_declare(ptr %7, !222, !DIExpression(), !223)
  %8 = load ptr, ptr %4, align 4, !dbg !224
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !225
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !226
  store i32 %10, ptr %6, align 4, !dbg !227
  %11 = load i32, ptr %6, align 4, !dbg !228
  %12 = load ptr, ptr %4, align 4, !dbg !230
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !231
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !232
  %15 = sub i32 %11, %14, !dbg !233
  %16 = load ptr, ptr %4, align 4, !dbg !234
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !235
  %18 = load i32, ptr %17, align 4, !dbg !235
  %19 = icmp eq i32 %15, %18, !dbg !236
  br i1 %19, label %20, label %21, !dbg !237

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !238
  br label %50, !dbg !238

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !240
  %23 = add i32 %22, 1, !dbg !241
  store i32 %23, ptr %7, align 4, !dbg !242
  %24 = load ptr, ptr %4, align 4, !dbg !243
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !245
  %26 = load i32, ptr %6, align 4, !dbg !246
  %27 = load i32, ptr %7, align 4, !dbg !247
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !248
  %29 = load i32, ptr %6, align 4, !dbg !249
  %30 = icmp ne i32 %28, %29, !dbg !250
  br i1 %30, label %31, label %32, !dbg !251

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !252
  br label %50, !dbg !252

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 4, !dbg !254
  %34 = load ptr, ptr %4, align 4, !dbg !255
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !256
  %36 = load ptr, ptr %35, align 4, !dbg !256
  %37 = load i32, ptr %6, align 4, !dbg !257
  %38 = load ptr, ptr %4, align 4, !dbg !258
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !259
  %40 = load i32, ptr %39, align 4, !dbg !259
  %41 = urem i32 %37, %40, !dbg !260
  %42 = getelementptr inbounds ptr, ptr %36, i32 %41, !dbg !255
  store ptr %33, ptr %42, align 4, !dbg !261
  %43 = load ptr, ptr %4, align 4, !dbg !262
  %44 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %43, i32 0, i32 1, !dbg !263
  %45 = load i32, ptr %6, align 4, !dbg !264
  %46 = call i32 @vatomic32_await_eq_acq(ptr noundef %44, i32 noundef %45), !dbg !265
  %47 = load ptr, ptr %4, align 4, !dbg !266
  %48 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %47, i32 0, i32 1, !dbg !267
  %49 = load i32, ptr %7, align 4, !dbg !268
  call void @vatomic32_write_rel(ptr noundef %48, i32 noundef %49), !dbg !269
  store i32 0, ptr %3, align 4, !dbg !270
  br label %50, !dbg !270

50:                                               ; preds = %32, %31, %20
  %51 = load i32, ptr %3, align 4, !dbg !271
  ret i32 %51, !dbg !271
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_backoff(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !272 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !277, !DIExpression(), !278)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !279, !DIExpression(), !280)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !281, !DIExpression(), !282)
  ret void, !dbg !283
}

; Function Attrs: noinline nounwind optnone
define internal i32 @xbo_nop() #0 !dbg !284 {
  %1 = alloca i32, align 4
    #dbg_declare(ptr %1, !285, !DIExpression(), !287)
  store volatile i32 0, ptr %1, align 4, !dbg !287
  %2 = load volatile i32, ptr %1, align 4, !dbg !288
  ret i32 %2, !dbg !289
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !290 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !293, !DIExpression(), !294)
  ret void, !dbg !295
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !296 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !297, !DIExpression(), !298)
  store i32 0, ptr %2, align 4, !dbg !298
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 4), !dbg !299
  call void @launch_threads(i32 noundef 2, ptr noundef @writer), !dbg !300
    #dbg_declare(ptr %3, !301, !DIExpression(), !302)
  store ptr null, ptr %3, align 4, !dbg !302
  %5 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %3), !dbg !303
  store i32 %5, ptr %2, align 4, !dbg !304
  %6 = load i32, ptr %2, align 4, !dbg !305
  %7 = icmp eq i32 %6, 0, !dbg !305
  br i1 %7, label %8, label %9, !dbg !308

8:                                                ; preds = %0
  br label %10, !dbg !308

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 74, ptr noundef @__PRETTY_FUNCTION__.main) #5, !dbg !305
  unreachable, !dbg !305

10:                                               ; preds = %8
    #dbg_declare(ptr %4, !309, !DIExpression(), !310)
  %11 = load ptr, ptr %3, align 4, !dbg !311
  %12 = load i32, ptr %11, align 4, !dbg !312
  store i32 %12, ptr %4, align 4, !dbg !310
  %13 = load i32, ptr %4, align 4, !dbg !313
  %14 = urem i32 %13, 10, !dbg !313
  %15 = icmp eq i32 %14, 1, !dbg !313
  br i1 %15, label %16, label %17, !dbg !316

16:                                               ; preds = %10
  br label %18, !dbg !316

17:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 79, ptr noundef @__PRETTY_FUNCTION__.main) #5, !dbg !313
  unreachable, !dbg !313

18:                                               ; preds = %16
  %19 = load i32, ptr %4, align 4, !dbg !317
  %20 = icmp ule i32 %19, 21, !dbg !317
  br i1 %20, label %21, label %22, !dbg !320

21:                                               ; preds = %18
  br label %23, !dbg !320

22:                                               ; preds = %18
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 80, ptr noundef @__PRETTY_FUNCTION__.main) #5, !dbg !317
  unreachable, !dbg !317

23:                                               ; preds = %21
  %24 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %3), !dbg !321
  store i32 %24, ptr %2, align 4, !dbg !322
  %25 = load i32, ptr %2, align 4, !dbg !323
  %26 = icmp eq i32 %25, 0, !dbg !323
  br i1 %26, label %27, label %28, !dbg !326

27:                                               ; preds = %23
  br label %29, !dbg !326

28:                                               ; preds = %23
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 84, ptr noundef @__PRETTY_FUNCTION__.main) #5, !dbg !323
  unreachable, !dbg !323

29:                                               ; preds = %27
  %30 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %3), !dbg !327
  store i32 %30, ptr %2, align 4, !dbg !328
  %31 = load i32, ptr %2, align 4, !dbg !329
  %32 = icmp eq i32 %31, 1, !dbg !329
  br i1 %32, label %33, label %34, !dbg !332

33:                                               ; preds = %29
  br label %35, !dbg !332

34:                                               ; preds = %29
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.main) #5, !dbg !329
  unreachable, !dbg !329

35:                                               ; preds = %33
  br label %36, !dbg !333

36:                                               ; preds = %35
  br label %37, !dbg !334

37:                                               ; preds = %36
  %38 = load i32, ptr %2, align 4, !dbg !336
  br label %39, !dbg !336

39:                                               ; preds = %37
  %40 = load i32, ptr %4, align 4, !dbg !338
  br label %41, !dbg !338

41:                                               ; preds = %39
  br label %42, !dbg !340

42:                                               ; preds = %41
  br label %43, !dbg !338

43:                                               ; preds = %42
  br label %44, !dbg !336

44:                                               ; preds = %43
  br label %45, !dbg !334

45:                                               ; preds = %44
  ret i32 0, !dbg !342
}

; Function Attrs: noinline nounwind optnone
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !343 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !346, !DIExpression(), !347)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !348, !DIExpression(), !349)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !350, !DIExpression(), !351)
  %7 = load ptr, ptr %5, align 4, !dbg !352
  %8 = icmp ne ptr %7, null, !dbg !352
  br i1 %8, label %9, label %11, !dbg !352

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !355

10:                                               ; preds = %9
  br label %12, !dbg !355

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #5, !dbg !352
  unreachable, !dbg !352

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !356
  %14 = icmp ne i32 %13, 0, !dbg !356
  br i1 %14, label %15, label %17, !dbg !356

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !359

16:                                               ; preds = %15
  br label %18, !dbg !359

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #5, !dbg !356
  unreachable, !dbg !356

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 4, !dbg !360
  %20 = load ptr, ptr %4, align 4, !dbg !361
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !362
  store ptr %19, ptr %21, align 4, !dbg !363
  %22 = load i32, ptr %6, align 4, !dbg !364
  %23 = load ptr, ptr %4, align 4, !dbg !365
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !366
  store i32 %22, ptr %24, align 4, !dbg !367
  %25 = load ptr, ptr %4, align 4, !dbg !368
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !369
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !370
  %27 = load ptr, ptr %4, align 4, !dbg !371
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !372
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !373
  %29 = load ptr, ptr %4, align 4, !dbg !374
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !375
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !376
  %31 = load ptr, ptr %4, align 4, !dbg !377
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !378
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !379
  ret void, !dbg !380
}

; Function Attrs: noinline nounwind optnone
define internal void @launch_threads(i32 noundef %0, ptr noundef %1) #0 !dbg !381 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !384, !DIExpression(), !385)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !386, !DIExpression(), !387)
    #dbg_declare(ptr %5, !388, !DIExpression(), !389)
  %6 = load i32, ptr %3, align 4, !dbg !390
  %7 = mul i32 16, %6, !dbg !391
  %8 = call noalias ptr @malloc(i32 noundef %7) #6, !dbg !392
  store ptr %8, ptr %5, align 4, !dbg !389
  %9 = load ptr, ptr %5, align 4, !dbg !393
  %10 = load i32, ptr %3, align 4, !dbg !394
  %11 = load ptr, ptr %4, align 4, !dbg !395
  call void @create_threads(ptr noundef %9, i32 noundef %10, ptr noundef %11, i1 noundef zeroext true), !dbg !396
  %12 = load ptr, ptr %5, align 4, !dbg !397
  %13 = load i32, ptr %3, align 4, !dbg !398
  call void @await_threads(ptr noundef %12, i32 noundef %13), !dbg !399
  %14 = load ptr, ptr %5, align 4, !dbg !400
  call void @free(ptr noundef %14) #7, !dbg !401
  ret void, !dbg !402
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !403 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !406, !DIExpression(), !407)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !408, !DIExpression(), !409)
    #dbg_declare(ptr %6, !410, !DIExpression(), !411)
    #dbg_declare(ptr %7, !412, !DIExpression(), !413)
  %8 = load ptr, ptr %4, align 4, !dbg !414
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !415
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !416
  store i32 %10, ptr %6, align 4, !dbg !417
  %11 = load i32, ptr %6, align 4, !dbg !418
  %12 = add i32 %11, 1, !dbg !419
  store i32 %12, ptr %7, align 4, !dbg !420
  %13 = load i32, ptr %6, align 4, !dbg !421
  %14 = load ptr, ptr %4, align 4, !dbg !423
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !424
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !425
  %17 = icmp eq i32 %13, %16, !dbg !426
  br i1 %17, label %18, label %19, !dbg !427

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !428
  br label %47, !dbg !428

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 4, !dbg !430
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !432
  %22 = load i32, ptr %6, align 4, !dbg !433
  %23 = load i32, ptr %7, align 4, !dbg !434
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !435
  %25 = load i32, ptr %6, align 4, !dbg !436
  %26 = icmp ne i32 %24, %25, !dbg !437
  br i1 %26, label %27, label %28, !dbg !438

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !439
  br label %47, !dbg !439

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 4, !dbg !441
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !442
  %31 = load ptr, ptr %30, align 4, !dbg !442
  %32 = load i32, ptr %6, align 4, !dbg !443
  %33 = load ptr, ptr %4, align 4, !dbg !444
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !445
  %35 = load i32, ptr %34, align 4, !dbg !445
  %36 = urem i32 %32, %35, !dbg !446
  %37 = getelementptr inbounds ptr, ptr %31, i32 %36, !dbg !441
  %38 = load ptr, ptr %37, align 4, !dbg !441
  %39 = load ptr, ptr %5, align 4, !dbg !447
  store ptr %38, ptr %39, align 4, !dbg !448
  %40 = load ptr, ptr %4, align 4, !dbg !449
  %41 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %40, i32 0, i32 3, !dbg !450
  %42 = load i32, ptr %6, align 4, !dbg !451
  %43 = call i32 @vatomic32_await_eq_rlx(ptr noundef %41, i32 noundef %42), !dbg !452
  %44 = load ptr, ptr %4, align 4, !dbg !453
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 3, !dbg !454
  %46 = load i32, ptr %7, align 4, !dbg !455
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %46), !dbg !456
  store i32 0, ptr %3, align 4, !dbg !457
  br label %47, !dbg !457

47:                                               ; preds = %28, %27, %18
  %48 = load i32, ptr %3, align 4, !dbg !458
  ret i32 %48, !dbg !458
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !459 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !465, !DIExpression(), !466)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !467, !srcloc !468
    #dbg_declare(ptr %3, !469, !DIExpression(), !470)
  %5 = load ptr, ptr %2, align 4, !dbg !471
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !472
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !473
  store i32 %7, ptr %4, align 4, !dbg !473
  %8 = load i32, ptr %4, align 4, !dbg !473
  store i32 %8, ptr %3, align 4, !dbg !470
  call void asm sideeffect "", "~{memory}"() #7, !dbg !474, !srcloc !475
  %9 = load i32, ptr %3, align 4, !dbg !476
  ret i32 %9, !dbg !477
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !478 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !479, !DIExpression(), !480)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !481, !srcloc !482
    #dbg_declare(ptr %3, !483, !DIExpression(), !484)
  %5 = load ptr, ptr %2, align 4, !dbg !485
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !486
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !487
  store i32 %7, ptr %4, align 4, !dbg !487
  %8 = load i32, ptr %4, align 4, !dbg !487
  store i32 %8, ptr %3, align 4, !dbg !484
  call void asm sideeffect "", "~{memory}"() #7, !dbg !488, !srcloc !489
  %9 = load i32, ptr %3, align 4, !dbg !490
  ret i32 %9, !dbg !491
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !492 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !496, !DIExpression(), !497)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !498, !DIExpression(), !499)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !500, !DIExpression(), !501)
    #dbg_declare(ptr %7, !502, !DIExpression(), !503)
  %10 = load i32, ptr %5, align 4, !dbg !504
  store i32 %10, ptr %7, align 4, !dbg !503
  call void asm sideeffect "", "~{memory}"() #7, !dbg !505, !srcloc !506
  %11 = load ptr, ptr %4, align 4, !dbg !507
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !508
  %13 = load i32, ptr %6, align 4, !dbg !509
  store i32 %13, ptr %8, align 4, !dbg !510
  %14 = load i32, ptr %7, align 4, !dbg !510
  %15 = load i32, ptr %8, align 4, !dbg !510
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !510
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !510
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !510
  br i1 %18, label %20, label %19, !dbg !510

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !510
  br label %20, !dbg !510

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !510
  store i8 %21, ptr %9, align 1, !dbg !510
  %22 = load i8, ptr %9, align 1, !dbg !510
  %23 = trunc i8 %22 to i1, !dbg !510
  call void asm sideeffect "", "~{memory}"() #7, !dbg !511, !srcloc !512
  %24 = load i32, ptr %7, align 4, !dbg !513
  ret i32 %24, !dbg !514
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !515 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !519, !DIExpression(), !520)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !521, !DIExpression(), !522)
    #dbg_declare(ptr %5, !523, !DIExpression(), !524)
  %8 = load i32, ptr %4, align 4, !dbg !525
  store i32 %8, ptr %5, align 4, !dbg !524
    #dbg_declare(ptr %6, !526, !DIExpression(), !527)
  store i32 0, ptr %6, align 4, !dbg !527
    #dbg_declare(ptr %7, !528, !DIExpression(), !530)
  store i32 0, ptr %7, align 4, !dbg !530
  br label %9, !dbg !530

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !531
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !531
  store i32 %11, ptr %6, align 4, !dbg !531
  %12 = load i32, ptr %4, align 4, !dbg !531
  %13 = icmp ne i32 %11, %12, !dbg !531
  %14 = zext i1 %13 to i32, !dbg !531
  store i32 %14, ptr %7, align 4, !dbg !531
  %15 = load i32, ptr %7, align 4, !dbg !531
  %16 = icmp ne i32 %15, 0, !dbg !530
  br i1 %16, label %17, label %21, !dbg !530

17:                                               ; preds = %9
  br label %18, !dbg !533

18:                                               ; preds = %17
  br label %19, !dbg !535

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !537
  store i32 %20, ptr %5, align 4, !dbg !538
  br label %9, !dbg !531, !llvm.loop !539

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !541
  ret i32 %22, !dbg !542
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !543 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !546, !DIExpression(), !547)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !548, !DIExpression(), !549)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !550, !srcloc !551
  %6 = load ptr, ptr %3, align 4, !dbg !552
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !553
  %8 = load i32, ptr %4, align 4, !dbg !554
  store i32 %8, ptr %5, align 4, !dbg !555
  %9 = load i32, ptr %5, align 4, !dbg !555
  store atomic i32 %9, ptr %7 release, align 4, !dbg !555
  call void asm sideeffect "", "~{memory}"() #7, !dbg !556, !srcloc !557
  ret void, !dbg !558
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !559 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !560, !DIExpression(), !561)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !562, !DIExpression(), !563)
  %5 = load ptr, ptr %3, align 4, !dbg !564
  %6 = load i32, ptr %4, align 4, !dbg !565
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !566
  ret void, !dbg !567
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !568 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !569, !DIExpression(), !570)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !571, !DIExpression(), !572)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !573, !srcloc !574
  %6 = load ptr, ptr %3, align 4, !dbg !575
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !576
  %8 = load i32, ptr %4, align 4, !dbg !577
  store i32 %8, ptr %5, align 4, !dbg !578
  %9 = load i32, ptr %5, align 4, !dbg !578
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !578
  call void asm sideeffect "", "~{memory}"() #7, !dbg !579, !srcloc !580
  ret void, !dbg !581
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #2

; Function Attrs: noinline nounwind optnone
define internal void @create_threads(ptr noundef %0, i32 noundef %1, ptr noundef %2, i1 noundef zeroext %3) #0 !dbg !582 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !585, !DIExpression(), !586)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !587, !DIExpression(), !588)
  store ptr %2, ptr %7, align 4
    #dbg_declare(ptr %7, !589, !DIExpression(), !590)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !591, !DIExpression(), !592)
    #dbg_declare(ptr %9, !593, !DIExpression(), !594)
  store i32 0, ptr %9, align 4, !dbg !594
  store i32 0, ptr %9, align 4, !dbg !595
  br label %11, !dbg !597

11:                                               ; preds = %41, %4
  %12 = load i32, ptr %9, align 4, !dbg !598
  %13 = load i32, ptr %6, align 4, !dbg !600
  %14 = icmp ult i32 %12, %13, !dbg !601
  br i1 %14, label %15, label %44, !dbg !602

15:                                               ; preds = %11
  %16 = load i32, ptr %9, align 4, !dbg !603
  %17 = load ptr, ptr %5, align 4, !dbg !605
  %18 = load i32, ptr %9, align 4, !dbg !606
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 %18, !dbg !605
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !607
  store i32 %16, ptr %20, align 4, !dbg !608
  %21 = load ptr, ptr %7, align 4, !dbg !609
  %22 = load ptr, ptr %5, align 4, !dbg !610
  %23 = load i32, ptr %9, align 4, !dbg !611
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 %23, !dbg !610
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !612
  store ptr %21, ptr %25, align 4, !dbg !613
  %26 = load i8, ptr %8, align 1, !dbg !614
  %27 = trunc i8 %26 to i1, !dbg !614
  %28 = load ptr, ptr %5, align 4, !dbg !615
  %29 = load i32, ptr %9, align 4, !dbg !616
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i32 %29, !dbg !615
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !617
  %32 = zext i1 %27 to i8, !dbg !618
  store i8 %32, ptr %31, align 4, !dbg !618
  %33 = load ptr, ptr %5, align 4, !dbg !619
  %34 = load i32, ptr %9, align 4, !dbg !620
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i32 %34, !dbg !619
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !621
  %37 = load ptr, ptr %5, align 4, !dbg !622
  %38 = load i32, ptr %9, align 4, !dbg !623
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i32 %38, !dbg !622
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #7, !dbg !624
  br label %41, !dbg !625

41:                                               ; preds = %15
  %42 = load i32, ptr %9, align 4, !dbg !626
  %43 = add i32 %42, 1, !dbg !626
  store i32 %43, ptr %9, align 4, !dbg !626
  br label %11, !dbg !627, !llvm.loop !628

44:                                               ; preds = %11
  ret void, !dbg !630
}

; Function Attrs: noinline nounwind optnone
define internal void @await_threads(ptr noundef %0, i32 noundef %1) #0 !dbg !631 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !634, !DIExpression(), !635)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !636, !DIExpression(), !637)
    #dbg_declare(ptr %5, !638, !DIExpression(), !639)
  store i32 0, ptr %5, align 4, !dbg !639
  store i32 0, ptr %5, align 4, !dbg !640
  br label %6, !dbg !642

6:                                                ; preds = %17, %2
  %7 = load i32, ptr %5, align 4, !dbg !643
  %8 = load i32, ptr %4, align 4, !dbg !645
  %9 = icmp ult i32 %7, %8, !dbg !646
  br i1 %9, label %10, label %20, !dbg !647

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 4, !dbg !648
  %12 = load i32, ptr %5, align 4, !dbg !650
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i32 %12, !dbg !648
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !651
  %15 = load i32, ptr %14, align 4, !dbg !651
  %16 = call i32 @pthread_join(i32 noundef %15, ptr noundef null), !dbg !652
  br label %17, !dbg !653

17:                                               ; preds = %10
  %18 = load i32, ptr %5, align 4, !dbg !654
  %19 = add i32 %18, 1, !dbg !654
  store i32 %19, ptr %5, align 4, !dbg !654
  br label %6, !dbg !655, !llvm.loop !656

20:                                               ; preds = %6
  ret void, !dbg !658
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal ptr @common_run(ptr noundef %0) #0 !dbg !659 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !660, !DIExpression(), !661)
    #dbg_declare(ptr %3, !662, !DIExpression(), !663)
  %4 = load ptr, ptr %2, align 4, !dbg !664
  store ptr %4, ptr %3, align 4, !dbg !663
  %5 = load ptr, ptr %3, align 4, !dbg !665
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !667
  %7 = load i8, ptr %6, align 4, !dbg !667
  %8 = trunc i8 %7 to i1, !dbg !667
  br i1 %8, label %9, label %13, !dbg !668

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 4, !dbg !669
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !670
  %12 = load i32, ptr %11, align 4, !dbg !670
  call void @set_cpu_affinity(i32 noundef %12), !dbg !671
  br label %13, !dbg !671

13:                                               ; preds = %9, %1
  %14 = load ptr, ptr %3, align 4, !dbg !672
  %15 = getelementptr inbounds %struct.run_info_t, ptr %14, i32 0, i32 3, !dbg !673
  %16 = load ptr, ptr %15, align 4, !dbg !673
  %17 = load ptr, ptr %3, align 4, !dbg !674
  %18 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 0, i32 1, !dbg !675
  %19 = load i32, ptr %18, align 4, !dbg !675
  %20 = inttoptr i32 %19 to ptr, !dbg !676
  %21 = call ptr %16(ptr noundef %20), !dbg !672
  ret ptr %21, !dbg !677
}

; Function Attrs: noinline nounwind optnone
define internal void @set_cpu_affinity(i32 noundef %0) #0 !dbg !678 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !681, !DIExpression(), !682)
  br label %3, !dbg !683

3:                                                ; preds = %1
  br label %4, !dbg !684

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !686
  br label %6, !dbg !686

6:                                                ; preds = %4
  br label %7, !dbg !688

7:                                                ; preds = %6
  br label %8, !dbg !686

8:                                                ; preds = %7
  br label %9, !dbg !684

9:                                                ; preds = %8
  ret void, !dbg !690
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #4

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !691 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !692, !DIExpression(), !693)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !694, !DIExpression(), !695)
    #dbg_declare(ptr %5, !696, !DIExpression(), !697)
  %8 = load i32, ptr %4, align 4, !dbg !698
  store i32 %8, ptr %5, align 4, !dbg !697
    #dbg_declare(ptr %6, !699, !DIExpression(), !700)
  store i32 0, ptr %6, align 4, !dbg !700
    #dbg_declare(ptr %7, !701, !DIExpression(), !703)
  store i32 0, ptr %7, align 4, !dbg !703
  br label %9, !dbg !703

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !704
  %11 = call i32 @vatomic32_read_rlx(ptr noundef %10), !dbg !704
  store i32 %11, ptr %6, align 4, !dbg !704
  %12 = load i32, ptr %4, align 4, !dbg !704
  %13 = icmp ne i32 %11, %12, !dbg !704
  %14 = zext i1 %13 to i32, !dbg !704
  store i32 %14, ptr %7, align 4, !dbg !704
  %15 = load i32, ptr %7, align 4, !dbg !704
  %16 = icmp ne i32 %15, 0, !dbg !703
  br i1 %16, label %17, label %21, !dbg !703

17:                                               ; preds = %9
  br label %18, !dbg !706

18:                                               ; preds = %17
  br label %19, !dbg !708

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !710
  store i32 %20, ptr %5, align 4, !dbg !711
  br label %9, !dbg !704, !llvm.loop !712

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !714
  ret i32 %22, !dbg !715
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold noreturn nounwind }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!126, !127, !128, !129, !130, !131, !132}
!llvm.ident = !{!133}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !49, line: 41, type: !125, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !46, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_mpmc_check_full.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "e7a44f249222d5a9d3b7afb83d2f87ff")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !18, !21, !22, !23, !28}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !17, line: 18, baseType: !7)
!17 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !19)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !20, line: 85, baseType: !7)
!20 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !24)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !25, line: 26, baseType: !26)
!25 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !27, line: 42, baseType: !7)
!27 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !30, line: 46, baseType: !31)
!30 = !DIFile(filename: "libvsync/test/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c0e764b4717a6c250de9f7099604c45")
!31 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !30, line: 41, size: 128, elements: !32)
!32 = !{!33, !37, !38, !41}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !31, file: !30, line: 42, baseType: !34, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !35, line: 27, baseType: !36)
!35 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!36 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !31, file: !30, line: 43, baseType: !14, size: 32, offset: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !31, file: !30, line: 44, baseType: !39, size: 8, offset: 64)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !15, line: 52, baseType: !40)
!40 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !31, file: !30, line: 45, baseType: !42, size: 32, offset: 96)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !30, line: 39, baseType: !43)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!44 = !DISubroutineType(types: !45)
!45 = !{!21, !21}
!46 = !{!47, !54, !59, !65, !70, !75, !77, !82, !0, !100, !103, !105, !110, !115, !120}
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !49, line: 74, type: !50, isLocal: true, isDefinition: true)
!49 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_full.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "e7a44f249222d5a9d3b7afb83d2f87ff")
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 192, elements: !52)
!51 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!52 = !{!53}
!53 = !DISubrange(count: 24)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !49, line: 74, type: !56, isLocal: true, isDefinition: true)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 408, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 51)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !49, line: 74, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 120, elements: !63)
!62 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !51)
!63 = !{!64}
!64 = !DISubrange(count: 15)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !49, line: 79, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 176, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 22)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !49, line: 80, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 208, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 26)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !49, line: 88, type: !72, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !49, line: 39, type: !79, isLocal: false, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 128, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 4)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !49, line: 40, type: !84, isLocal: false, isDefinition: true)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !85, line: 40, baseType: !86)
!85 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !85, line: 31, size: 192, elements: !87)
!87 = !{!88, !94, !95, !96, !97, !99}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !86, file: !85, line: 32, baseType: !89, size: 32, align: 32)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !90, line: 35, baseType: !91)
!90 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !90, line: 33, size: 32, align: 32, elements: !92)
!92 = !{!93}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !91, file: !90, line: 34, baseType: !23, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "ptail", scope: !86, file: !85, line: 33, baseType: !89, size: 32, align: 32, offset: 32)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "chead", scope: !86, file: !85, line: 35, baseType: !89, size: 32, align: 32, offset: 64)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "ctail", scope: !86, file: !85, line: 36, baseType: !89, size: 32, align: 32, offset: 96)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !86, file: !85, line: 38, baseType: !98, size: 32, offset: 128)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !86, file: !85, line: 39, baseType: !23, size: 32, offset: 160)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !85, line: 52, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 120, elements: !63)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !85, line: 52, type: !67, isLocal: true, isDefinition: true)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !85, line: 52, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 392, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 49)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !85, line: 52, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 488, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 61)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !85, line: 53, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 152, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 19)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !85, line: 53, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 248, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 31)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 128, elements: !80)
!126 = !{i32 7, !"Dwarf Version", i32 5}
!127 = !{i32 2, !"Debug Info Version", i32 3}
!128 = !{i32 1, !"wchar_size", i32 4}
!129 = !{i32 1, !"min_enum_size", i32 4}
!130 = !{i32 8, !"PIC Level", i32 2}
!131 = !{i32 7, !"PIE Level", i32 2}
!132 = !{i32 7, !"frame-pointer", i32 2}
!133 = !{!"Debian clang version 19.1.7 (3+b1)"}
!134 = distinct !DISubprogram(name: "sched_yield", scope: !49, file: !49, line: 23, type: !135, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!135 = !DISubroutineType(types: !136)
!136 = !{!137}
!137 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!138 = !DILocation(line: 25, column: 5, scope: !134)
!139 = distinct !DISubprogram(name: "writer", scope: !49, file: !49, line: 44, type: !44, scopeLine: 45, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !140)
!140 = !{}
!141 = !DILocalVariable(name: "arg", arg: 1, scope: !139, file: !49, line: 44, type: !21)
!142 = !DILocation(line: 44, column: 14, scope: !139)
!143 = !DILocalVariable(name: "tid", scope: !139, file: !49, line: 46, type: !14)
!144 = !DILocation(line: 46, column: 13, scope: !139)
!145 = !DILocation(line: 46, column: 40, scope: !139)
!146 = !DILocation(line: 46, column: 28, scope: !139)
!147 = !DILocalVariable(name: "xbo", scope: !139, file: !49, line: 48, type: !148)
!148 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !149, line: 49, baseType: !150)
!149 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!150 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !149, line: 45, size: 128, elements: !151)
!151 = !{!152, !153, !154, !155}
!152 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !150, file: !149, line: 46, baseType: !23, size: 32)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !150, file: !149, line: 46, baseType: !23, size: 32, offset: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !150, file: !149, line: 47, baseType: !23, size: 32, offset: 64)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !150, file: !149, line: 48, baseType: !23, size: 32, offset: 96)
!156 = !DILocation(line: 48, column: 11, scope: !139)
!157 = !DILocation(line: 49, column: 5, scope: !139)
!158 = !DILocalVariable(name: "i", scope: !159, file: !49, line: 51, type: !14)
!159 = distinct !DILexicalBlock(scope: !139, file: !49, line: 51, column: 5)
!160 = !DILocation(line: 51, column: 18, scope: !159)
!161 = !DILocation(line: 51, column: 10, scope: !159)
!162 = !DILocation(line: 51, column: 25, scope: !163)
!163 = distinct !DILexicalBlock(scope: !159, file: !49, line: 51, column: 5)
!164 = !DILocation(line: 51, column: 27, scope: !163)
!165 = !DILocation(line: 51, column: 5, scope: !159)
!166 = !DILocalVariable(name: "idx", scope: !167, file: !49, line: 52, type: !14)
!167 = distinct !DILexicalBlock(scope: !163, file: !49, line: 51, column: 42)
!168 = !DILocation(line: 52, column: 17, scope: !167)
!169 = !DILocation(line: 52, column: 23, scope: !167)
!170 = !DILocation(line: 52, column: 27, scope: !167)
!171 = !DILocation(line: 52, column: 38, scope: !167)
!172 = !DILocation(line: 52, column: 36, scope: !167)
!173 = !DILocation(line: 53, column: 23, scope: !167)
!174 = !DILocation(line: 53, column: 27, scope: !167)
!175 = !DILocation(line: 53, column: 56, scope: !167)
!176 = !DILocation(line: 53, column: 54, scope: !167)
!177 = !DILocation(line: 53, column: 58, scope: !167)
!178 = !DILocation(line: 53, column: 15, scope: !167)
!179 = !DILocation(line: 53, column: 9, scope: !167)
!180 = !DILocation(line: 53, column: 21, scope: !167)
!181 = !DILocation(line: 54, column: 9, scope: !167)
!182 = !DILocation(line: 54, column: 50, scope: !167)
!183 = !DILocation(line: 54, column: 44, scope: !167)
!184 = !DILocation(line: 54, column: 16, scope: !167)
!185 = !DILocation(line: 54, column: 56, scope: !167)
!186 = !DILocation(line: 55, column: 13, scope: !187)
!187 = distinct !DILexicalBlock(scope: !167, file: !49, line: 54, column: 77)
!188 = distinct !{!188, !181, !189, !190}
!189 = !DILocation(line: 56, column: 9, scope: !167)
!190 = !{!"llvm.loop.mustprogress"}
!191 = !DILocation(line: 57, column: 9, scope: !167)
!192 = !DILocation(line: 58, column: 5, scope: !167)
!193 = !DILocation(line: 51, column: 38, scope: !163)
!194 = !DILocation(line: 51, column: 5, scope: !163)
!195 = distinct !{!195, !165, !196, !190}
!196 = !DILocation(line: 58, column: 5, scope: !159)
!197 = !DILocation(line: 59, column: 5, scope: !139)
!198 = distinct !DISubprogram(name: "xbo_init", scope: !149, file: !149, line: 65, type: !199, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!199 = !DISubroutineType(types: !200)
!200 = !{null, !201, !23, !23, !23}
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 32)
!202 = !DILocalVariable(name: "xbo", arg: 1, scope: !198, file: !149, line: 65, type: !201)
!203 = !DILocation(line: 65, column: 17, scope: !198)
!204 = !DILocalVariable(name: "min", arg: 2, scope: !198, file: !149, line: 65, type: !23)
!205 = !DILocation(line: 65, column: 32, scope: !198)
!206 = !DILocalVariable(name: "max", arg: 3, scope: !198, file: !149, line: 65, type: !23)
!207 = !DILocation(line: 65, column: 47, scope: !198)
!208 = !DILocalVariable(name: "factor", arg: 4, scope: !198, file: !149, line: 65, type: !23)
!209 = !DILocation(line: 65, column: 62, scope: !198)
!210 = !DILocation(line: 72, column: 1, scope: !198)
!211 = distinct !DISubprogram(name: "bounded_mpmc_enq", scope: !85, file: !85, line: 75, type: !212, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!212 = !DISubroutineType(types: !213)
!213 = !{!214, !215, !21}
!214 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!216 = !DILocalVariable(name: "q", arg: 1, scope: !211, file: !85, line: 75, type: !215)
!217 = !DILocation(line: 75, column: 34, scope: !211)
!218 = !DILocalVariable(name: "v", arg: 2, scope: !211, file: !85, line: 75, type: !21)
!219 = !DILocation(line: 75, column: 43, scope: !211)
!220 = !DILocalVariable(name: "curr", scope: !211, file: !85, line: 77, type: !23)
!221 = !DILocation(line: 77, column: 15, scope: !211)
!222 = !DILocalVariable(name: "next", scope: !211, file: !85, line: 77, type: !23)
!223 = !DILocation(line: 77, column: 21, scope: !211)
!224 = !DILocation(line: 80, column: 32, scope: !211)
!225 = !DILocation(line: 80, column: 35, scope: !211)
!226 = !DILocation(line: 80, column: 12, scope: !211)
!227 = !DILocation(line: 80, column: 10, scope: !211)
!228 = !DILocation(line: 81, column: 9, scope: !229)
!229 = distinct !DILexicalBlock(scope: !211, file: !85, line: 81, column: 9)
!230 = !DILocation(line: 81, column: 36, scope: !229)
!231 = !DILocation(line: 81, column: 39, scope: !229)
!232 = !DILocation(line: 81, column: 16, scope: !229)
!233 = !DILocation(line: 81, column: 14, scope: !229)
!234 = !DILocation(line: 81, column: 49, scope: !229)
!235 = !DILocation(line: 81, column: 52, scope: !229)
!236 = !DILocation(line: 81, column: 46, scope: !229)
!237 = !DILocation(line: 81, column: 9, scope: !211)
!238 = !DILocation(line: 82, column: 9, scope: !239)
!239 = distinct !DILexicalBlock(scope: !229, file: !85, line: 81, column: 58)
!240 = !DILocation(line: 84, column: 12, scope: !211)
!241 = !DILocation(line: 84, column: 17, scope: !211)
!242 = !DILocation(line: 84, column: 10, scope: !211)
!243 = !DILocation(line: 85, column: 32, scope: !244)
!244 = distinct !DILexicalBlock(scope: !211, file: !85, line: 85, column: 9)
!245 = !DILocation(line: 85, column: 35, scope: !244)
!246 = !DILocation(line: 85, column: 42, scope: !244)
!247 = !DILocation(line: 85, column: 48, scope: !244)
!248 = !DILocation(line: 85, column: 9, scope: !244)
!249 = !DILocation(line: 85, column: 57, scope: !244)
!250 = !DILocation(line: 85, column: 54, scope: !244)
!251 = !DILocation(line: 85, column: 9, scope: !211)
!252 = !DILocation(line: 86, column: 9, scope: !253)
!253 = distinct !DILexicalBlock(scope: !244, file: !85, line: 85, column: 63)
!254 = !DILocation(line: 89, column: 30, scope: !211)
!255 = !DILocation(line: 89, column: 5, scope: !211)
!256 = !DILocation(line: 89, column: 8, scope: !211)
!257 = !DILocation(line: 89, column: 12, scope: !211)
!258 = !DILocation(line: 89, column: 19, scope: !211)
!259 = !DILocation(line: 89, column: 22, scope: !211)
!260 = !DILocation(line: 89, column: 17, scope: !211)
!261 = !DILocation(line: 89, column: 28, scope: !211)
!262 = !DILocation(line: 92, column: 29, scope: !211)
!263 = !DILocation(line: 92, column: 32, scope: !211)
!264 = !DILocation(line: 92, column: 39, scope: !211)
!265 = !DILocation(line: 92, column: 5, scope: !211)
!266 = !DILocation(line: 93, column: 26, scope: !211)
!267 = !DILocation(line: 93, column: 29, scope: !211)
!268 = !DILocation(line: 93, column: 36, scope: !211)
!269 = !DILocation(line: 93, column: 5, scope: !211)
!270 = !DILocation(line: 95, column: 5, scope: !211)
!271 = !DILocation(line: 96, column: 1, scope: !211)
!272 = distinct !DISubprogram(name: "xbo_backoff", scope: !149, file: !149, line: 84, type: !273, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!273 = !DISubroutineType(types: !274)
!274 = !{null, !201, !275, !275}
!275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 32)
!276 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_cb", file: !149, line: 43, baseType: !135)
!277 = !DILocalVariable(name: "xbo", arg: 1, scope: !272, file: !149, line: 84, type: !201)
!278 = !DILocation(line: 84, column: 20, scope: !272)
!279 = !DILocalVariable(name: "nop", arg: 2, scope: !272, file: !149, line: 84, type: !275)
!280 = !DILocation(line: 84, column: 33, scope: !272)
!281 = !DILocalVariable(name: "cb", arg: 3, scope: !272, file: !149, line: 84, type: !275)
!282 = !DILocation(line: 84, column: 46, scope: !272)
!283 = !DILocation(line: 98, column: 1, scope: !272)
!284 = distinct !DISubprogram(name: "xbo_nop", scope: !149, file: !149, line: 115, type: !135, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!285 = !DILocalVariable(name: "k", scope: !284, file: !149, line: 117, type: !286)
!286 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !137)
!287 = !DILocation(line: 117, column: 18, scope: !284)
!288 = !DILocation(line: 118, column: 12, scope: !284)
!289 = !DILocation(line: 118, column: 5, scope: !284)
!290 = distinct !DISubprogram(name: "xbo_reset", scope: !149, file: !149, line: 106, type: !291, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!291 = !DISubroutineType(types: !292)
!292 = !{null, !201}
!293 = !DILocalVariable(name: "xbo", arg: 1, scope: !290, file: !149, line: 106, type: !201)
!294 = !DILocation(line: 106, column: 18, scope: !290)
!295 = !DILocation(line: 111, column: 1, scope: !290)
!296 = distinct !DISubprogram(name: "main", scope: !49, file: !49, line: 63, type: !135, scopeLine: 64, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !140)
!297 = !DILocalVariable(name: "ret", scope: !296, file: !49, line: 65, type: !214)
!298 = !DILocation(line: 65, column: 19, scope: !296)
!299 = !DILocation(line: 67, column: 5, scope: !296)
!300 = !DILocation(line: 69, column: 5, scope: !296)
!301 = !DILocalVariable(name: "r", scope: !296, file: !49, line: 71, type: !21)
!302 = !DILocation(line: 71, column: 11, scope: !296)
!303 = !DILocation(line: 73, column: 11, scope: !296)
!304 = !DILocation(line: 73, column: 9, scope: !296)
!305 = !DILocation(line: 74, column: 5, scope: !306)
!306 = distinct !DILexicalBlock(scope: !307, file: !49, line: 74, column: 5)
!307 = distinct !DILexicalBlock(scope: !296, file: !49, line: 74, column: 5)
!308 = !DILocation(line: 74, column: 5, scope: !307)
!309 = !DILocalVariable(name: "dequeued", scope: !296, file: !49, line: 77, type: !14)
!310 = !DILocation(line: 77, column: 13, scope: !296)
!311 = !DILocation(line: 77, column: 37, scope: !296)
!312 = !DILocation(line: 77, column: 24, scope: !296)
!313 = !DILocation(line: 79, column: 5, scope: !314)
!314 = distinct !DILexicalBlock(scope: !315, file: !49, line: 79, column: 5)
!315 = distinct !DILexicalBlock(scope: !296, file: !49, line: 79, column: 5)
!316 = !DILocation(line: 79, column: 5, scope: !315)
!317 = !DILocation(line: 80, column: 5, scope: !318)
!318 = distinct !DILexicalBlock(scope: !319, file: !49, line: 80, column: 5)
!319 = distinct !DILexicalBlock(scope: !296, file: !49, line: 80, column: 5)
!320 = !DILocation(line: 80, column: 5, scope: !319)
!321 = !DILocation(line: 83, column: 11, scope: !296)
!322 = !DILocation(line: 83, column: 9, scope: !296)
!323 = !DILocation(line: 84, column: 5, scope: !324)
!324 = distinct !DILexicalBlock(scope: !325, file: !49, line: 84, column: 5)
!325 = distinct !DILexicalBlock(scope: !296, file: !49, line: 84, column: 5)
!326 = !DILocation(line: 84, column: 5, scope: !325)
!327 = !DILocation(line: 87, column: 11, scope: !296)
!328 = !DILocation(line: 87, column: 9, scope: !296)
!329 = !DILocation(line: 88, column: 5, scope: !330)
!330 = distinct !DILexicalBlock(scope: !331, file: !49, line: 88, column: 5)
!331 = distinct !DILexicalBlock(scope: !296, file: !49, line: 88, column: 5)
!332 = !DILocation(line: 88, column: 5, scope: !331)
!333 = !DILocation(line: 90, column: 5, scope: !296)
!334 = !DILocation(line: 90, column: 5, scope: !335)
!335 = distinct !DILexicalBlock(scope: !296, file: !49, line: 90, column: 5)
!336 = !DILocation(line: 90, column: 5, scope: !337)
!337 = distinct !DILexicalBlock(scope: !335, file: !49, line: 90, column: 5)
!338 = !DILocation(line: 90, column: 5, scope: !339)
!339 = distinct !DILexicalBlock(scope: !337, file: !49, line: 90, column: 5)
!340 = !DILocation(line: 90, column: 5, scope: !341)
!341 = distinct !DILexicalBlock(scope: !339, file: !49, line: 90, column: 5)
!342 = !DILocation(line: 92, column: 5, scope: !296)
!343 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !85, file: !85, line: 50, type: !344, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!344 = !DISubroutineType(types: !345)
!345 = !{null, !215, !98, !23}
!346 = !DILocalVariable(name: "q", arg: 1, scope: !343, file: !85, line: 50, type: !215)
!347 = !DILocation(line: 50, column: 35, scope: !343)
!348 = !DILocalVariable(name: "b", arg: 2, scope: !343, file: !85, line: 50, type: !98)
!349 = !DILocation(line: 50, column: 45, scope: !343)
!350 = !DILocalVariable(name: "s", arg: 3, scope: !343, file: !85, line: 50, type: !23)
!351 = !DILocation(line: 50, column: 58, scope: !343)
!352 = !DILocation(line: 52, column: 5, scope: !353)
!353 = distinct !DILexicalBlock(scope: !354, file: !85, line: 52, column: 5)
!354 = distinct !DILexicalBlock(scope: !343, file: !85, line: 52, column: 5)
!355 = !DILocation(line: 52, column: 5, scope: !354)
!356 = !DILocation(line: 53, column: 5, scope: !357)
!357 = distinct !DILexicalBlock(scope: !358, file: !85, line: 53, column: 5)
!358 = distinct !DILexicalBlock(scope: !343, file: !85, line: 53, column: 5)
!359 = !DILocation(line: 53, column: 5, scope: !358)
!360 = !DILocation(line: 55, column: 15, scope: !343)
!361 = !DILocation(line: 55, column: 5, scope: !343)
!362 = !DILocation(line: 55, column: 8, scope: !343)
!363 = !DILocation(line: 55, column: 13, scope: !343)
!364 = !DILocation(line: 56, column: 15, scope: !343)
!365 = !DILocation(line: 56, column: 5, scope: !343)
!366 = !DILocation(line: 56, column: 8, scope: !343)
!367 = !DILocation(line: 56, column: 13, scope: !343)
!368 = !DILocation(line: 57, column: 21, scope: !343)
!369 = !DILocation(line: 57, column: 24, scope: !343)
!370 = !DILocation(line: 57, column: 5, scope: !343)
!371 = !DILocation(line: 58, column: 21, scope: !343)
!372 = !DILocation(line: 58, column: 24, scope: !343)
!373 = !DILocation(line: 58, column: 5, scope: !343)
!374 = !DILocation(line: 59, column: 21, scope: !343)
!375 = !DILocation(line: 59, column: 24, scope: !343)
!376 = !DILocation(line: 59, column: 5, scope: !343)
!377 = !DILocation(line: 60, column: 21, scope: !343)
!378 = !DILocation(line: 60, column: 24, scope: !343)
!379 = !DILocation(line: 60, column: 5, scope: !343)
!380 = !DILocation(line: 61, column: 1, scope: !343)
!381 = distinct !DISubprogram(name: "launch_threads", scope: !30, file: !30, line: 119, type: !382, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!382 = !DISubroutineType(types: !383)
!383 = !{null, !14, !42}
!384 = !DILocalVariable(name: "thread_count", arg: 1, scope: !381, file: !30, line: 119, type: !14)
!385 = !DILocation(line: 119, column: 24, scope: !381)
!386 = !DILocalVariable(name: "fun", arg: 2, scope: !381, file: !30, line: 119, type: !42)
!387 = !DILocation(line: 119, column: 51, scope: !381)
!388 = !DILocalVariable(name: "threads", scope: !381, file: !30, line: 121, type: !28)
!389 = !DILocation(line: 121, column: 17, scope: !381)
!390 = !DILocation(line: 121, column: 55, scope: !381)
!391 = !DILocation(line: 121, column: 53, scope: !381)
!392 = !DILocation(line: 121, column: 27, scope: !381)
!393 = !DILocation(line: 123, column: 20, scope: !381)
!394 = !DILocation(line: 123, column: 29, scope: !381)
!395 = !DILocation(line: 123, column: 43, scope: !381)
!396 = !DILocation(line: 123, column: 5, scope: !381)
!397 = !DILocation(line: 125, column: 19, scope: !381)
!398 = !DILocation(line: 125, column: 28, scope: !381)
!399 = !DILocation(line: 125, column: 5, scope: !381)
!400 = !DILocation(line: 127, column: 10, scope: !381)
!401 = !DILocation(line: 127, column: 5, scope: !381)
!402 = !DILocation(line: 128, column: 1, scope: !381)
!403 = distinct !DISubprogram(name: "bounded_mpmc_deq", scope: !85, file: !85, line: 111, type: !404, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!404 = !DISubroutineType(types: !405)
!405 = !{!214, !215, !98}
!406 = !DILocalVariable(name: "q", arg: 1, scope: !403, file: !85, line: 111, type: !215)
!407 = !DILocation(line: 111, column: 34, scope: !403)
!408 = !DILocalVariable(name: "v", arg: 2, scope: !403, file: !85, line: 111, type: !98)
!409 = !DILocation(line: 111, column: 44, scope: !403)
!410 = !DILocalVariable(name: "curr", scope: !403, file: !85, line: 113, type: !23)
!411 = !DILocation(line: 113, column: 15, scope: !403)
!412 = !DILocalVariable(name: "next", scope: !403, file: !85, line: 113, type: !23)
!413 = !DILocation(line: 113, column: 21, scope: !403)
!414 = !DILocation(line: 116, column: 32, scope: !403)
!415 = !DILocation(line: 116, column: 35, scope: !403)
!416 = !DILocation(line: 116, column: 12, scope: !403)
!417 = !DILocation(line: 116, column: 10, scope: !403)
!418 = !DILocation(line: 117, column: 12, scope: !403)
!419 = !DILocation(line: 117, column: 17, scope: !403)
!420 = !DILocation(line: 117, column: 10, scope: !403)
!421 = !DILocation(line: 118, column: 9, scope: !422)
!422 = distinct !DILexicalBlock(scope: !403, file: !85, line: 118, column: 9)
!423 = !DILocation(line: 118, column: 37, scope: !422)
!424 = !DILocation(line: 118, column: 40, scope: !422)
!425 = !DILocation(line: 118, column: 17, scope: !422)
!426 = !DILocation(line: 118, column: 14, scope: !422)
!427 = !DILocation(line: 118, column: 9, scope: !403)
!428 = !DILocation(line: 119, column: 9, scope: !429)
!429 = distinct !DILexicalBlock(scope: !422, file: !85, line: 118, column: 48)
!430 = !DILocation(line: 121, column: 32, scope: !431)
!431 = distinct !DILexicalBlock(scope: !403, file: !85, line: 121, column: 9)
!432 = !DILocation(line: 121, column: 35, scope: !431)
!433 = !DILocation(line: 121, column: 42, scope: !431)
!434 = !DILocation(line: 121, column: 48, scope: !431)
!435 = !DILocation(line: 121, column: 9, scope: !431)
!436 = !DILocation(line: 121, column: 57, scope: !431)
!437 = !DILocation(line: 121, column: 54, scope: !431)
!438 = !DILocation(line: 121, column: 9, scope: !403)
!439 = !DILocation(line: 122, column: 9, scope: !440)
!440 = distinct !DILexicalBlock(scope: !431, file: !85, line: 121, column: 63)
!441 = !DILocation(line: 125, column: 10, scope: !403)
!442 = !DILocation(line: 125, column: 13, scope: !403)
!443 = !DILocation(line: 125, column: 17, scope: !403)
!444 = !DILocation(line: 125, column: 24, scope: !403)
!445 = !DILocation(line: 125, column: 27, scope: !403)
!446 = !DILocation(line: 125, column: 22, scope: !403)
!447 = !DILocation(line: 125, column: 6, scope: !403)
!448 = !DILocation(line: 125, column: 8, scope: !403)
!449 = !DILocation(line: 128, column: 29, scope: !403)
!450 = !DILocation(line: 128, column: 32, scope: !403)
!451 = !DILocation(line: 128, column: 39, scope: !403)
!452 = !DILocation(line: 128, column: 5, scope: !403)
!453 = !DILocation(line: 129, column: 26, scope: !403)
!454 = !DILocation(line: 129, column: 29, scope: !403)
!455 = !DILocation(line: 129, column: 36, scope: !403)
!456 = !DILocation(line: 129, column: 5, scope: !403)
!457 = !DILocation(line: 131, column: 5, scope: !403)
!458 = !DILocation(line: 132, column: 1, scope: !403)
!459 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !460, file: !460, line: 179, type: !461, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!460 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!461 = !DISubroutineType(types: !462)
!462 = !{!23, !463}
!463 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !464, size: 32)
!464 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !89)
!465 = !DILocalVariable(name: "a", arg: 1, scope: !459, file: !460, line: 179, type: !463)
!466 = !DILocation(line: 179, column: 39, scope: !459)
!467 = !DILocation(line: 181, column: 5, scope: !459)
!468 = !{i64 2148174498}
!469 = !DILocalVariable(name: "tmp", scope: !459, file: !460, line: 182, type: !23)
!470 = !DILocation(line: 182, column: 15, scope: !459)
!471 = !DILocation(line: 182, column: 49, scope: !459)
!472 = !DILocation(line: 182, column: 52, scope: !459)
!473 = !DILocation(line: 182, column: 32, scope: !459)
!474 = !DILocation(line: 183, column: 5, scope: !459)
!475 = !{i64 2148174538}
!476 = !DILocation(line: 184, column: 12, scope: !459)
!477 = !DILocation(line: 184, column: 5, scope: !459)
!478 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !460, file: !460, line: 193, type: !461, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!479 = !DILocalVariable(name: "a", arg: 1, scope: !478, file: !460, line: 193, type: !463)
!480 = !DILocation(line: 193, column: 39, scope: !478)
!481 = !DILocation(line: 195, column: 5, scope: !478)
!482 = !{i64 2148174576}
!483 = !DILocalVariable(name: "tmp", scope: !478, file: !460, line: 196, type: !23)
!484 = !DILocation(line: 196, column: 15, scope: !478)
!485 = !DILocation(line: 196, column: 49, scope: !478)
!486 = !DILocation(line: 196, column: 52, scope: !478)
!487 = !DILocation(line: 196, column: 32, scope: !478)
!488 = !DILocation(line: 197, column: 5, scope: !478)
!489 = !{i64 2148174616}
!490 = !DILocation(line: 198, column: 12, scope: !478)
!491 = !DILocation(line: 198, column: 5, scope: !478)
!492 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !460, file: !460, line: 1099, type: !493, scopeLine: 1100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!493 = !DISubroutineType(types: !494)
!494 = !{!23, !495, !23, !23}
!495 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!496 = !DILocalVariable(name: "a", arg: 1, scope: !492, file: !460, line: 1099, type: !495)
!497 = !DILocation(line: 1099, column: 36, scope: !492)
!498 = !DILocalVariable(name: "e", arg: 2, scope: !492, file: !460, line: 1099, type: !23)
!499 = !DILocation(line: 1099, column: 49, scope: !492)
!500 = !DILocalVariable(name: "v", arg: 3, scope: !492, file: !460, line: 1099, type: !23)
!501 = !DILocation(line: 1099, column: 62, scope: !492)
!502 = !DILocalVariable(name: "exp", scope: !492, file: !460, line: 1101, type: !23)
!503 = !DILocation(line: 1101, column: 15, scope: !492)
!504 = !DILocation(line: 1101, column: 32, scope: !492)
!505 = !DILocation(line: 1102, column: 5, scope: !492)
!506 = !{i64 2148179432}
!507 = !DILocation(line: 1103, column: 34, scope: !492)
!508 = !DILocation(line: 1103, column: 37, scope: !492)
!509 = !DILocation(line: 1103, column: 58, scope: !492)
!510 = !DILocation(line: 1103, column: 5, scope: !492)
!511 = !DILocation(line: 1105, column: 5, scope: !492)
!512 = !{i64 2148179474}
!513 = !DILocation(line: 1106, column: 12, scope: !492)
!514 = !DILocation(line: 1106, column: 5, scope: !492)
!515 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !516, file: !516, line: 4390, type: !517, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!516 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!517 = !DISubroutineType(types: !518)
!518 = !{!23, !463, !23}
!519 = !DILocalVariable(name: "a", arg: 1, scope: !515, file: !516, line: 4390, type: !463)
!520 = !DILocation(line: 4390, column: 43, scope: !515)
!521 = !DILocalVariable(name: "c", arg: 2, scope: !515, file: !516, line: 4390, type: !23)
!522 = !DILocation(line: 4390, column: 56, scope: !515)
!523 = !DILocalVariable(name: "ret", scope: !515, file: !516, line: 4392, type: !23)
!524 = !DILocation(line: 4392, column: 15, scope: !515)
!525 = !DILocation(line: 4392, column: 21, scope: !515)
!526 = !DILocalVariable(name: "o", scope: !515, file: !516, line: 4393, type: !23)
!527 = !DILocation(line: 4393, column: 15, scope: !515)
!528 = !DILocalVariable(name: "tmp", scope: !529, file: !516, line: 4394, type: !137)
!529 = distinct !DILexicalBlock(scope: !515, file: !516, line: 4394, column: 5)
!530 = !DILocation(line: 4394, column: 5, scope: !529)
!531 = !DILocation(line: 4394, column: 5, scope: !532)
!532 = distinct !DILexicalBlock(scope: !529, file: !516, line: 4394, column: 5)
!533 = !DILocation(line: 4395, column: 9, scope: !534)
!534 = distinct !DILexicalBlock(scope: !532, file: !516, line: 4394, column: 52)
!535 = !DILocation(line: 4395, column: 9, scope: !536)
!536 = distinct !DILexicalBlock(scope: !534, file: !516, line: 4395, column: 9)
!537 = !DILocation(line: 4396, column: 15, scope: !534)
!538 = !DILocation(line: 4396, column: 13, scope: !534)
!539 = distinct !{!539, !530, !540, !190}
!540 = !DILocation(line: 4397, column: 5, scope: !529)
!541 = !DILocation(line: 4398, column: 12, scope: !515)
!542 = !DILocation(line: 4398, column: 5, scope: !515)
!543 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !460, file: !460, line: 428, type: !544, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!544 = !DISubroutineType(types: !545)
!545 = !{null, !495, !23}
!546 = !DILocalVariable(name: "a", arg: 1, scope: !543, file: !460, line: 428, type: !495)
!547 = !DILocation(line: 428, column: 34, scope: !543)
!548 = !DILocalVariable(name: "v", arg: 2, scope: !543, file: !460, line: 428, type: !23)
!549 = !DILocation(line: 428, column: 47, scope: !543)
!550 = !DILocation(line: 430, column: 5, scope: !543)
!551 = !{i64 2148175902}
!552 = !DILocation(line: 431, column: 23, scope: !543)
!553 = !DILocation(line: 431, column: 26, scope: !543)
!554 = !DILocation(line: 431, column: 30, scope: !543)
!555 = !DILocation(line: 431, column: 5, scope: !543)
!556 = !DILocation(line: 432, column: 5, scope: !543)
!557 = !{i64 2148175942}
!558 = !DILocation(line: 433, column: 1, scope: !543)
!559 = distinct !DISubprogram(name: "vatomic32_init", scope: !516, file: !516, line: 4190, type: !544, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!560 = !DILocalVariable(name: "a", arg: 1, scope: !559, file: !516, line: 4190, type: !495)
!561 = !DILocation(line: 4190, column: 29, scope: !559)
!562 = !DILocalVariable(name: "v", arg: 2, scope: !559, file: !516, line: 4190, type: !23)
!563 = !DILocation(line: 4190, column: 42, scope: !559)
!564 = !DILocation(line: 4192, column: 21, scope: !559)
!565 = !DILocation(line: 4192, column: 24, scope: !559)
!566 = !DILocation(line: 4192, column: 5, scope: !559)
!567 = !DILocation(line: 4193, column: 1, scope: !559)
!568 = distinct !DISubprogram(name: "vatomic32_write", scope: !460, file: !460, line: 415, type: !544, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!569 = !DILocalVariable(name: "a", arg: 1, scope: !568, file: !460, line: 415, type: !495)
!570 = !DILocation(line: 415, column: 30, scope: !568)
!571 = !DILocalVariable(name: "v", arg: 2, scope: !568, file: !460, line: 415, type: !23)
!572 = !DILocation(line: 415, column: 43, scope: !568)
!573 = !DILocation(line: 417, column: 5, scope: !568)
!574 = !{i64 2148175824}
!575 = !DILocation(line: 418, column: 23, scope: !568)
!576 = !DILocation(line: 418, column: 26, scope: !568)
!577 = !DILocation(line: 418, column: 30, scope: !568)
!578 = !DILocation(line: 418, column: 5, scope: !568)
!579 = !DILocation(line: 419, column: 5, scope: !568)
!580 = !{i64 2148175864}
!581 = !DILocation(line: 420, column: 1, scope: !568)
!582 = distinct !DISubprogram(name: "create_threads", scope: !30, file: !30, line: 91, type: !583, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!583 = !DISubroutineType(types: !584)
!584 = !{null, !28, !14, !42, !39}
!585 = !DILocalVariable(name: "threads", arg: 1, scope: !582, file: !30, line: 91, type: !28)
!586 = !DILocation(line: 91, column: 28, scope: !582)
!587 = !DILocalVariable(name: "num_threads", arg: 2, scope: !582, file: !30, line: 91, type: !14)
!588 = !DILocation(line: 91, column: 45, scope: !582)
!589 = !DILocalVariable(name: "fun", arg: 3, scope: !582, file: !30, line: 91, type: !42)
!590 = !DILocation(line: 91, column: 71, scope: !582)
!591 = !DILocalVariable(name: "bind", arg: 4, scope: !582, file: !30, line: 92, type: !39)
!592 = !DILocation(line: 92, column: 24, scope: !582)
!593 = !DILocalVariable(name: "i", scope: !582, file: !30, line: 94, type: !14)
!594 = !DILocation(line: 94, column: 13, scope: !582)
!595 = !DILocation(line: 95, column: 12, scope: !596)
!596 = distinct !DILexicalBlock(scope: !582, file: !30, line: 95, column: 5)
!597 = !DILocation(line: 95, column: 10, scope: !596)
!598 = !DILocation(line: 95, column: 17, scope: !599)
!599 = distinct !DILexicalBlock(scope: !596, file: !30, line: 95, column: 5)
!600 = !DILocation(line: 95, column: 21, scope: !599)
!601 = !DILocation(line: 95, column: 19, scope: !599)
!602 = !DILocation(line: 95, column: 5, scope: !596)
!603 = !DILocation(line: 96, column: 40, scope: !604)
!604 = distinct !DILexicalBlock(scope: !599, file: !30, line: 95, column: 39)
!605 = !DILocation(line: 96, column: 9, scope: !604)
!606 = !DILocation(line: 96, column: 17, scope: !604)
!607 = !DILocation(line: 96, column: 20, scope: !604)
!608 = !DILocation(line: 96, column: 38, scope: !604)
!609 = !DILocation(line: 97, column: 40, scope: !604)
!610 = !DILocation(line: 97, column: 9, scope: !604)
!611 = !DILocation(line: 97, column: 17, scope: !604)
!612 = !DILocation(line: 97, column: 20, scope: !604)
!613 = !DILocation(line: 97, column: 38, scope: !604)
!614 = !DILocation(line: 98, column: 40, scope: !604)
!615 = !DILocation(line: 98, column: 9, scope: !604)
!616 = !DILocation(line: 98, column: 17, scope: !604)
!617 = !DILocation(line: 98, column: 20, scope: !604)
!618 = !DILocation(line: 98, column: 38, scope: !604)
!619 = !DILocation(line: 99, column: 25, scope: !604)
!620 = !DILocation(line: 99, column: 33, scope: !604)
!621 = !DILocation(line: 99, column: 36, scope: !604)
!622 = !DILocation(line: 99, column: 55, scope: !604)
!623 = !DILocation(line: 99, column: 63, scope: !604)
!624 = !DILocation(line: 99, column: 9, scope: !604)
!625 = !DILocation(line: 100, column: 5, scope: !604)
!626 = !DILocation(line: 95, column: 35, scope: !599)
!627 = !DILocation(line: 95, column: 5, scope: !599)
!628 = distinct !{!628, !602, !629, !190}
!629 = !DILocation(line: 100, column: 5, scope: !596)
!630 = !DILocation(line: 102, column: 1, scope: !582)
!631 = distinct !DISubprogram(name: "await_threads", scope: !30, file: !30, line: 105, type: !632, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!632 = !DISubroutineType(types: !633)
!633 = !{null, !28, !14}
!634 = !DILocalVariable(name: "threads", arg: 1, scope: !631, file: !30, line: 105, type: !28)
!635 = !DILocation(line: 105, column: 27, scope: !631)
!636 = !DILocalVariable(name: "num_threads", arg: 2, scope: !631, file: !30, line: 105, type: !14)
!637 = !DILocation(line: 105, column: 44, scope: !631)
!638 = !DILocalVariable(name: "i", scope: !631, file: !30, line: 107, type: !14)
!639 = !DILocation(line: 107, column: 13, scope: !631)
!640 = !DILocation(line: 108, column: 12, scope: !641)
!641 = distinct !DILexicalBlock(scope: !631, file: !30, line: 108, column: 5)
!642 = !DILocation(line: 108, column: 10, scope: !641)
!643 = !DILocation(line: 108, column: 17, scope: !644)
!644 = distinct !DILexicalBlock(scope: !641, file: !30, line: 108, column: 5)
!645 = !DILocation(line: 108, column: 21, scope: !644)
!646 = !DILocation(line: 108, column: 19, scope: !644)
!647 = !DILocation(line: 108, column: 5, scope: !641)
!648 = !DILocation(line: 109, column: 22, scope: !649)
!649 = distinct !DILexicalBlock(scope: !644, file: !30, line: 108, column: 39)
!650 = !DILocation(line: 109, column: 30, scope: !649)
!651 = !DILocation(line: 109, column: 33, scope: !649)
!652 = !DILocation(line: 109, column: 9, scope: !649)
!653 = !DILocation(line: 110, column: 5, scope: !649)
!654 = !DILocation(line: 108, column: 35, scope: !644)
!655 = !DILocation(line: 108, column: 5, scope: !644)
!656 = distinct !{!656, !647, !657, !190}
!657 = !DILocation(line: 110, column: 5, scope: !641)
!658 = !DILocation(line: 111, column: 1, scope: !631)
!659 = distinct !DISubprogram(name: "common_run", scope: !30, file: !30, line: 51, type: !44, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!660 = !DILocalVariable(name: "args", arg: 1, scope: !659, file: !30, line: 51, type: !21)
!661 = !DILocation(line: 51, column: 18, scope: !659)
!662 = !DILocalVariable(name: "run_info", scope: !659, file: !30, line: 53, type: !28)
!663 = !DILocation(line: 53, column: 17, scope: !659)
!664 = !DILocation(line: 53, column: 42, scope: !659)
!665 = !DILocation(line: 55, column: 9, scope: !666)
!666 = distinct !DILexicalBlock(scope: !659, file: !30, line: 55, column: 9)
!667 = !DILocation(line: 55, column: 19, scope: !666)
!668 = !DILocation(line: 55, column: 9, scope: !659)
!669 = !DILocation(line: 56, column: 26, scope: !666)
!670 = !DILocation(line: 56, column: 36, scope: !666)
!671 = !DILocation(line: 56, column: 9, scope: !666)
!672 = !DILocation(line: 60, column: 12, scope: !659)
!673 = !DILocation(line: 60, column: 22, scope: !659)
!674 = !DILocation(line: 60, column: 38, scope: !659)
!675 = !DILocation(line: 60, column: 48, scope: !659)
!676 = !DILocation(line: 60, column: 30, scope: !659)
!677 = !DILocation(line: 60, column: 5, scope: !659)
!678 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !30, file: !30, line: 69, type: !679, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !14}
!681 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !678, file: !30, line: 69, type: !14)
!682 = !DILocation(line: 69, column: 26, scope: !678)
!683 = !DILocation(line: 86, column: 5, scope: !678)
!684 = !DILocation(line: 86, column: 5, scope: !685)
!685 = distinct !DILexicalBlock(scope: !678, file: !30, line: 86, column: 5)
!686 = !DILocation(line: 86, column: 5, scope: !687)
!687 = distinct !DILexicalBlock(scope: !685, file: !30, line: 86, column: 5)
!688 = !DILocation(line: 86, column: 5, scope: !689)
!689 = distinct !DILexicalBlock(scope: !687, file: !30, line: 86, column: 5)
!690 = !DILocation(line: 88, column: 1, scope: !678)
!691 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !516, file: !516, line: 4407, type: !517, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !140)
!692 = !DILocalVariable(name: "a", arg: 1, scope: !691, file: !516, line: 4407, type: !463)
!693 = !DILocation(line: 4407, column: 43, scope: !691)
!694 = !DILocalVariable(name: "c", arg: 2, scope: !691, file: !516, line: 4407, type: !23)
!695 = !DILocation(line: 4407, column: 56, scope: !691)
!696 = !DILocalVariable(name: "ret", scope: !691, file: !516, line: 4409, type: !23)
!697 = !DILocation(line: 4409, column: 15, scope: !691)
!698 = !DILocation(line: 4409, column: 21, scope: !691)
!699 = !DILocalVariable(name: "o", scope: !691, file: !516, line: 4410, type: !23)
!700 = !DILocation(line: 4410, column: 15, scope: !691)
!701 = !DILocalVariable(name: "tmp", scope: !702, file: !516, line: 4411, type: !137)
!702 = distinct !DILexicalBlock(scope: !691, file: !516, line: 4411, column: 5)
!703 = !DILocation(line: 4411, column: 5, scope: !702)
!704 = !DILocation(line: 4411, column: 5, scope: !705)
!705 = distinct !DILexicalBlock(scope: !702, file: !516, line: 4411, column: 5)
!706 = !DILocation(line: 4412, column: 9, scope: !707)
!707 = distinct !DILexicalBlock(scope: !705, file: !516, line: 4411, column: 52)
!708 = !DILocation(line: 4412, column: 9, scope: !709)
!709 = distinct !DILexicalBlock(scope: !707, file: !516, line: 4412, column: 9)
!710 = !DILocation(line: 4413, column: 15, scope: !707)
!711 = !DILocation(line: 4413, column: 13, scope: !707)
!712 = distinct !{!712, !703, !713, !190}
!713 = !DILocation(line: 4414, column: 5, scope: !702)
!714 = !DILocation(line: 4415, column: 12, scope: !691)
!715 = !DILocation(line: 4415, column: 5, scope: !691)
