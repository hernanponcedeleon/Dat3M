; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_empty.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }

@g_val = dso_local global [4 x i32] zeroinitializer, align 4, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 4, !dbg !77
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !98
@.str = private unnamed_addr constant [14 x i8] c"idx < (2 * 2)\00", align 1, !dbg !29
@.str.1 = private unnamed_addr constant [52 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_empty.c\00", align 1, !dbg !36
@__PRETTY_FUNCTION__.reader = private unnamed_addr constant [21 x i8] c"void *reader(void *)\00", align 1, !dbg !41
@g_ret = dso_local global [4 x i32] zeroinitializer, align 4, !dbg !95
@.str.2 = private unnamed_addr constant [16 x i8] c"g_ret[idx] != 0\00", align 1, !dbg !47
@g_buf = dso_local global [4 x ptr] zeroinitializer, align 4, !dbg !72
@.str.3 = private unnamed_addr constant [17 x i8] c"found == (2 * 2)\00", align 1, !dbg !52
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !57
@.str.4 = private unnamed_addr constant [13 x i8] c"x == (2 * 2)\00", align 1, !dbg !62
@.str.5 = private unnamed_addr constant [27 x i8] c"ret == QUEUE_BOUNDED_EMPTY\00", align 1, !dbg !67
@.str.6 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !100
@.str.7 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !103
@.str.8 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1, !dbg !108
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1, !dbg !113
@.str.9 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !118
@.str.10 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !123

; Function Attrs: noinline nounwind optnone
define dso_local i32 @sched_yield() #0 !dbg !136 {
  ret i32 0, !dbg !140
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !141 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !145, !DIExpression(), !146)
    #dbg_declare(ptr %3, !147, !DIExpression(), !148)
  %7 = load ptr, ptr %2, align 4, !dbg !149
  %8 = ptrtoint ptr %7 to i32, !dbg !150
  store i32 %8, ptr %3, align 4, !dbg !148
    #dbg_declare(ptr %4, !151, !DIExpression(), !160)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !161
    #dbg_declare(ptr %5, !162, !DIExpression(), !164)
  store i32 0, ptr %5, align 4, !dbg !164
  br label %9, !dbg !165

9:                                                ; preds = %31, %1
  %10 = load i32, ptr %5, align 4, !dbg !166
  %11 = icmp ult i32 %10, 2, !dbg !168
  br i1 %11, label %12, label %34, !dbg !169

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !170, !DIExpression(), !172)
  %13 = load i32, ptr %3, align 4, !dbg !173
  %14 = mul i32 %13, 2, !dbg !174
  %15 = load i32, ptr %5, align 4, !dbg !175
  %16 = add i32 %14, %15, !dbg !176
  store i32 %16, ptr %6, align 4, !dbg !172
  %17 = load i32, ptr %3, align 4, !dbg !177
  %18 = mul i32 %17, 10, !dbg !178
  %19 = load i32, ptr %5, align 4, !dbg !179
  %20 = add i32 %18, %19, !dbg !180
  %21 = add i32 %20, 1, !dbg !181
  %22 = load i32, ptr %6, align 4, !dbg !182
  %23 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %22, !dbg !183
  store i32 %21, ptr %23, align 4, !dbg !184
  br label %24, !dbg !185

24:                                               ; preds = %29, %12
  %25 = load i32, ptr %6, align 4, !dbg !186
  %26 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %25, !dbg !187
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !188
  %28 = icmp ne i32 %27, 0, !dbg !189
  br i1 %28, label %29, label %30, !dbg !185

29:                                               ; preds = %24
  call void @verification_ignore(), !dbg !190
  br label %24, !dbg !185, !llvm.loop !192

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4), !dbg !195
  br label %31, !dbg !196

31:                                               ; preds = %30
  %32 = load i32, ptr %5, align 4, !dbg !197
  %33 = add i32 %32, 1, !dbg !197
  store i32 %33, ptr %5, align 4, !dbg !197
  br label %9, !dbg !198, !llvm.loop !199

34:                                               ; preds = %9
  ret ptr null, !dbg !201
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !202 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !206, !DIExpression(), !207)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !208, !DIExpression(), !209)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !210, !DIExpression(), !211)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !212, !DIExpression(), !213)
  ret void, !dbg !214
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !215 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !220, !DIExpression(), !221)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !222, !DIExpression(), !223)
    #dbg_declare(ptr %6, !224, !DIExpression(), !225)
    #dbg_declare(ptr %7, !226, !DIExpression(), !227)
  %8 = load ptr, ptr %4, align 4, !dbg !228
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !229
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !230
  store i32 %10, ptr %6, align 4, !dbg !231
  %11 = load i32, ptr %6, align 4, !dbg !232
  %12 = load ptr, ptr %4, align 4, !dbg !234
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !235
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !236
  %15 = sub i32 %11, %14, !dbg !237
  %16 = load ptr, ptr %4, align 4, !dbg !238
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !239
  %18 = load i32, ptr %17, align 4, !dbg !239
  %19 = icmp eq i32 %15, %18, !dbg !240
  br i1 %19, label %20, label %21, !dbg !241

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !242
  br label %50, !dbg !242

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !244
  %23 = add i32 %22, 1, !dbg !245
  store i32 %23, ptr %7, align 4, !dbg !246
  %24 = load ptr, ptr %4, align 4, !dbg !247
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !249
  %26 = load i32, ptr %6, align 4, !dbg !250
  %27 = load i32, ptr %7, align 4, !dbg !251
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !252
  %29 = load i32, ptr %6, align 4, !dbg !253
  %30 = icmp ne i32 %28, %29, !dbg !254
  br i1 %30, label %31, label %32, !dbg !255

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !256
  br label %50, !dbg !256

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 4, !dbg !258
  %34 = load ptr, ptr %4, align 4, !dbg !259
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !260
  %36 = load ptr, ptr %35, align 4, !dbg !260
  %37 = load i32, ptr %6, align 4, !dbg !261
  %38 = load ptr, ptr %4, align 4, !dbg !262
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !263
  %40 = load i32, ptr %39, align 4, !dbg !263
  %41 = urem i32 %37, %40, !dbg !264
  %42 = getelementptr inbounds ptr, ptr %36, i32 %41, !dbg !259
  store ptr %33, ptr %42, align 4, !dbg !265
  %43 = load ptr, ptr %4, align 4, !dbg !266
  %44 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %43, i32 0, i32 1, !dbg !267
  %45 = load i32, ptr %6, align 4, !dbg !268
  %46 = call i32 @vatomic32_await_eq_acq(ptr noundef %44, i32 noundef %45), !dbg !269
  %47 = load ptr, ptr %4, align 4, !dbg !270
  %48 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %47, i32 0, i32 1, !dbg !271
  %49 = load i32, ptr %7, align 4, !dbg !272
  call void @vatomic32_write_rel(ptr noundef %48, i32 noundef %49), !dbg !273
  store i32 0, ptr %3, align 4, !dbg !274
  br label %50, !dbg !274

50:                                               ; preds = %32, %31, %20
  %51 = load i32, ptr %3, align 4, !dbg !275
  ret i32 %51, !dbg !275
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_ignore() #0 !dbg !276 {
  call void @__VERIFIER_assume(i32 noundef 0), !dbg !280
  ret void, !dbg !281
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !282 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !285, !DIExpression(), !286)
  ret void, !dbg !287
}

; Function Attrs: noinline nounwind optnone
define dso_local ptr @reader(ptr noundef %0) #0 !dbg !288 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !289, !DIExpression(), !290)
    #dbg_declare(ptr %3, !291, !DIExpression(), !292)
  %7 = load ptr, ptr %2, align 4, !dbg !293
  %8 = ptrtoint ptr %7 to i32, !dbg !294
  store i32 %8, ptr %3, align 4, !dbg !292
  br label %9, !dbg !295

9:                                                ; preds = %1
  br label %10, !dbg !296

10:                                               ; preds = %9
  %11 = load i32, ptr %3, align 4, !dbg !298
  br label %12, !dbg !298

12:                                               ; preds = %10
  br label %13, !dbg !300

13:                                               ; preds = %12
  br label %14, !dbg !298

14:                                               ; preds = %13
  br label %15, !dbg !296

15:                                               ; preds = %14
    #dbg_declare(ptr %4, !302, !DIExpression(), !303)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !304
  br label %16, !dbg !305

16:                                               ; preds = %39, %15
    #dbg_declare(ptr %5, !306, !DIExpression(), !308)
  store ptr null, ptr %5, align 4, !dbg !308
  %17 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %5), !dbg !309
  %18 = icmp eq i32 %17, 0, !dbg !311
  br i1 %18, label %19, label %37, !dbg !312

19:                                               ; preds = %16
    #dbg_declare(ptr %6, !313, !DIExpression(), !315)
  %20 = call i32 @vatomic32_get_inc_rlx(ptr noundef @g_cs_x), !dbg !316
  store i32 %20, ptr %6, align 4, !dbg !315
  %21 = load i32, ptr %6, align 4, !dbg !317
  %22 = icmp ult i32 %21, 4, !dbg !317
  br i1 %22, label %23, label %24, !dbg !320

23:                                               ; preds = %19
  br label %25, !dbg !320

24:                                               ; preds = %19
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 86, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !317
  unreachable, !dbg !317

25:                                               ; preds = %23
  %26 = load ptr, ptr %5, align 4, !dbg !321
  %27 = load i32, ptr %26, align 4, !dbg !322
  %28 = load i32, ptr %6, align 4, !dbg !323
  %29 = getelementptr inbounds [4 x i32], ptr @g_ret, i32 0, i32 %28, !dbg !324
  store i32 %27, ptr %29, align 4, !dbg !325
  %30 = load i32, ptr %6, align 4, !dbg !326
  %31 = getelementptr inbounds [4 x i32], ptr @g_ret, i32 0, i32 %30, !dbg !326
  %32 = load i32, ptr %31, align 4, !dbg !326
  %33 = icmp ne i32 %32, 0, !dbg !326
  br i1 %33, label %34, label %35, !dbg !329

34:                                               ; preds = %25
  br label %36, !dbg !329

35:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !326
  unreachable, !dbg !326

36:                                               ; preds = %34
  br label %38, !dbg !330

37:                                               ; preds = %16
  call void @verification_ignore(), !dbg !331
  br label %38

38:                                               ; preds = %37, %36
  call void @xbo_reset(ptr noundef %4), !dbg !333
  br label %39, !dbg !334

39:                                               ; preds = %38
  %40 = call i32 @vatomic32_read_rlx(ptr noundef @g_cs_x), !dbg !335
  %41 = icmp ne i32 %40, 4, !dbg !336
  br i1 %41, label %16, label %42, !dbg !334, !llvm.loop !337

42:                                               ; preds = %39
  ret ptr null, !dbg !339
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !340 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !343, !DIExpression(), !344)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !345, !DIExpression(), !346)
    #dbg_declare(ptr %6, !347, !DIExpression(), !348)
    #dbg_declare(ptr %7, !349, !DIExpression(), !350)
  %8 = load ptr, ptr %4, align 4, !dbg !351
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !352
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !353
  store i32 %10, ptr %6, align 4, !dbg !354
  %11 = load i32, ptr %6, align 4, !dbg !355
  %12 = add i32 %11, 1, !dbg !356
  store i32 %12, ptr %7, align 4, !dbg !357
  %13 = load i32, ptr %6, align 4, !dbg !358
  %14 = load ptr, ptr %4, align 4, !dbg !360
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !361
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !362
  %17 = icmp eq i32 %13, %16, !dbg !363
  br i1 %17, label %18, label %19, !dbg !364

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !365
  br label %47, !dbg !365

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 4, !dbg !367
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !369
  %22 = load i32, ptr %6, align 4, !dbg !370
  %23 = load i32, ptr %7, align 4, !dbg !371
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !372
  %25 = load i32, ptr %6, align 4, !dbg !373
  %26 = icmp ne i32 %24, %25, !dbg !374
  br i1 %26, label %27, label %28, !dbg !375

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !376
  br label %47, !dbg !376

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 4, !dbg !378
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !379
  %31 = load ptr, ptr %30, align 4, !dbg !379
  %32 = load i32, ptr %6, align 4, !dbg !380
  %33 = load ptr, ptr %4, align 4, !dbg !381
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !382
  %35 = load i32, ptr %34, align 4, !dbg !382
  %36 = urem i32 %32, %35, !dbg !383
  %37 = getelementptr inbounds ptr, ptr %31, i32 %36, !dbg !378
  %38 = load ptr, ptr %37, align 4, !dbg !378
  %39 = load ptr, ptr %5, align 4, !dbg !384
  store ptr %38, ptr %39, align 4, !dbg !385
  %40 = load ptr, ptr %4, align 4, !dbg !386
  %41 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %40, i32 0, i32 3, !dbg !387
  %42 = load i32, ptr %6, align 4, !dbg !388
  %43 = call i32 @vatomic32_await_eq_rlx(ptr noundef %41, i32 noundef %42), !dbg !389
  %44 = load ptr, ptr %4, align 4, !dbg !390
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 3, !dbg !391
  %46 = load i32, ptr %7, align 4, !dbg !392
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %46), !dbg !393
  store i32 0, ptr %3, align 4, !dbg !394
  br label %47, !dbg !394

47:                                               ; preds = %28, %27, %18
  %48 = load i32, ptr %3, align 4, !dbg !395
  ret i32 %48, !dbg !395
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !396 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !401, !DIExpression(), !402)
  %3 = load ptr, ptr %2, align 4, !dbg !403
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !404
  ret i32 %4, !dbg !405
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !406 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !412, !DIExpression(), !413)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !414, !srcloc !415
    #dbg_declare(ptr %3, !416, !DIExpression(), !417)
  %5 = load ptr, ptr %2, align 4, !dbg !418
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !419
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !420
  store i32 %7, ptr %4, align 4, !dbg !420
  %8 = load i32, ptr %4, align 4, !dbg !420
  store i32 %8, ptr %3, align 4, !dbg !417
  call void asm sideeffect "", "~{memory}"() #5, !dbg !421, !srcloc !422
  %9 = load i32, ptr %3, align 4, !dbg !423
  ret i32 %9, !dbg !424
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !425 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 4
  %11 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 4), !dbg !426
    #dbg_declare(ptr %2, !427, !DIExpression(), !432)
    #dbg_declare(ptr %3, !433, !DIExpression(), !435)
  store i32 0, ptr %3, align 4, !dbg !435
  br label %12, !dbg !436

12:                                               ; preds = %21, %0
  %13 = load i32, ptr %3, align 4, !dbg !437
  %14 = icmp ult i32 %13, 2, !dbg !439
  br i1 %14, label %15, label %24, !dbg !440

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !441
  %17 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %16, !dbg !443
  %18 = load i32, ptr %3, align 4, !dbg !444
  %19 = inttoptr i32 %18 to ptr, !dbg !445
  %20 = call i32 @pthread_create(ptr noundef %17, ptr noundef null, ptr noundef @writer, ptr noundef %19) #5, !dbg !446
  br label %21, !dbg !447

21:                                               ; preds = %15
  %22 = load i32, ptr %3, align 4, !dbg !448
  %23 = add i32 %22, 1, !dbg !448
  store i32 %23, ptr %3, align 4, !dbg !448
  br label %12, !dbg !449, !llvm.loop !450

24:                                               ; preds = %12
    #dbg_declare(ptr %4, !452, !DIExpression(), !454)
  store i32 0, ptr %4, align 4, !dbg !454
  br label %25, !dbg !455

25:                                               ; preds = %35, %24
  %26 = load i32, ptr %4, align 4, !dbg !456
  %27 = icmp ult i32 %26, 2, !dbg !458
  br i1 %27, label %28, label %38, !dbg !459

28:                                               ; preds = %25
  %29 = load i32, ptr %4, align 4, !dbg !460
  %30 = add i32 2, %29, !dbg !462
  %31 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %30, !dbg !463
  %32 = load i32, ptr %4, align 4, !dbg !464
  %33 = inttoptr i32 %32 to ptr, !dbg !465
  %34 = call i32 @pthread_create(ptr noundef %31, ptr noundef null, ptr noundef @reader, ptr noundef %33) #5, !dbg !466
  br label %35, !dbg !467

35:                                               ; preds = %28
  %36 = load i32, ptr %4, align 4, !dbg !468
  %37 = add i32 %36, 1, !dbg !468
  store i32 %37, ptr %4, align 4, !dbg !468
  br label %25, !dbg !469, !llvm.loop !470

38:                                               ; preds = %25
    #dbg_declare(ptr %5, !472, !DIExpression(), !474)
  store i32 0, ptr %5, align 4, !dbg !474
  br label %39, !dbg !475

39:                                               ; preds = %47, %38
  %40 = load i32, ptr %5, align 4, !dbg !476
  %41 = icmp ult i32 %40, 4, !dbg !478
  br i1 %41, label %42, label %50, !dbg !479

42:                                               ; preds = %39
  %43 = load i32, ptr %5, align 4, !dbg !480
  %44 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %43, !dbg !482
  %45 = load i32, ptr %44, align 4, !dbg !482
  %46 = call i32 @pthread_join(i32 noundef %45, ptr noundef null), !dbg !483
  br label %47, !dbg !484

47:                                               ; preds = %42
  %48 = load i32, ptr %5, align 4, !dbg !485
  %49 = add i32 %48, 1, !dbg !485
  store i32 %49, ptr %5, align 4, !dbg !485
  br label %39, !dbg !486, !llvm.loop !487

50:                                               ; preds = %39
    #dbg_declare(ptr %6, !489, !DIExpression(), !490)
  store i32 0, ptr %6, align 4, !dbg !490
    #dbg_declare(ptr %7, !491, !DIExpression(), !493)
  store i32 0, ptr %7, align 4, !dbg !493
  br label %51, !dbg !494

51:                                               ; preds = %76, %50
  %52 = load i32, ptr %7, align 4, !dbg !495
  %53 = icmp slt i32 %52, 4, !dbg !497
  br i1 %53, label %54, label %79, !dbg !498

54:                                               ; preds = %51
    #dbg_declare(ptr %8, !499, !DIExpression(), !502)
  store i32 0, ptr %8, align 4, !dbg !502
  br label %55, !dbg !503

55:                                               ; preds = %72, %54
  %56 = load i32, ptr %8, align 4, !dbg !504
  %57 = icmp slt i32 %56, 4, !dbg !506
  br i1 %57, label %58, label %75, !dbg !507

58:                                               ; preds = %55
  %59 = load i32, ptr %7, align 4, !dbg !508
  %60 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %59, !dbg !511
  %61 = load i32, ptr %60, align 4, !dbg !511
  %62 = load i32, ptr %8, align 4, !dbg !512
  %63 = getelementptr inbounds [4 x i32], ptr @g_ret, i32 0, i32 %62, !dbg !513
  %64 = load i32, ptr %63, align 4, !dbg !513
  %65 = icmp eq i32 %61, %64, !dbg !514
  br i1 %65, label %66, label %71, !dbg !515

66:                                               ; preds = %58
  %67 = load i32, ptr %7, align 4, !dbg !516
  %68 = getelementptr inbounds [4 x i32], ptr @g_val, i32 0, i32 %67, !dbg !518
  store i32 16777215, ptr %68, align 4, !dbg !519
  %69 = load i32, ptr %6, align 4, !dbg !520
  %70 = add nsw i32 %69, 1, !dbg !520
  store i32 %70, ptr %6, align 4, !dbg !520
  br label %75, !dbg !521

71:                                               ; preds = %58
  br label %72, !dbg !522

72:                                               ; preds = %71
  %73 = load i32, ptr %8, align 4, !dbg !523
  %74 = add nsw i32 %73, 1, !dbg !523
  store i32 %74, ptr %8, align 4, !dbg !523
  br label %55, !dbg !524, !llvm.loop !525

75:                                               ; preds = %66, %55
  br label %76, !dbg !527

76:                                               ; preds = %75
  %77 = load i32, ptr %7, align 4, !dbg !528
  %78 = add nsw i32 %77, 1, !dbg !528
  store i32 %78, ptr %7, align 4, !dbg !528
  br label %51, !dbg !529, !llvm.loop !530

79:                                               ; preds = %51
  %80 = load i32, ptr %6, align 4, !dbg !532
  %81 = icmp eq i32 %80, 4, !dbg !532
  br i1 %81, label %82, label %83, !dbg !535

82:                                               ; preds = %79
  br label %84, !dbg !535

83:                                               ; preds = %79
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !532
  unreachable, !dbg !532

84:                                               ; preds = %82
    #dbg_declare(ptr %9, !536, !DIExpression(), !537)
  %85 = call i32 @vatomic32_read(ptr noundef @g_cs_x), !dbg !538
  store i32 %85, ptr %9, align 4, !dbg !537
  %86 = load i32, ptr %9, align 4, !dbg !539
  %87 = icmp eq i32 %86, 4, !dbg !539
  br i1 %87, label %88, label %89, !dbg !542

88:                                               ; preds = %84
  br label %90, !dbg !542

89:                                               ; preds = %84
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !539
  unreachable, !dbg !539

90:                                               ; preds = %88
    #dbg_declare(ptr %10, !543, !DIExpression(), !544)
  store ptr null, ptr %10, align 4, !dbg !544
    #dbg_declare(ptr %11, !545, !DIExpression(), !546)
  %91 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %10), !dbg !547
  store i32 %91, ptr %11, align 4, !dbg !546
  %92 = load i32, ptr %11, align 4, !dbg !548
  %93 = icmp eq i32 %92, 2, !dbg !548
  br i1 %93, label %94, label %95, !dbg !551

94:                                               ; preds = %90
  br label %96, !dbg !551

95:                                               ; preds = %90
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 134, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !548
  unreachable, !dbg !548

96:                                               ; preds = %94
  br label %97, !dbg !552

97:                                               ; preds = %96
  br label %98, !dbg !553

98:                                               ; preds = %97
  %99 = load ptr, ptr %10, align 4, !dbg !555
  br label %100, !dbg !555

100:                                              ; preds = %98
  %101 = load i32, ptr %11, align 4, !dbg !557
  br label %102, !dbg !557

102:                                              ; preds = %100
  %103 = load i32, ptr %9, align 4, !dbg !559
  br label %104, !dbg !559

104:                                              ; preds = %102
  br label %105, !dbg !561

105:                                              ; preds = %104
  br label %106, !dbg !559

106:                                              ; preds = %105
  br label %107, !dbg !557

107:                                              ; preds = %106
  br label %108, !dbg !555

108:                                              ; preds = %107
  br label %109, !dbg !553

109:                                              ; preds = %108
  ret i32 0, !dbg !563
}

; Function Attrs: noinline nounwind optnone
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !564 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !567, !DIExpression(), !568)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !569, !DIExpression(), !570)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !571, !DIExpression(), !572)
  %7 = load ptr, ptr %5, align 4, !dbg !573
  %8 = icmp ne ptr %7, null, !dbg !573
  br i1 %8, label %9, label %11, !dbg !573

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !576

10:                                               ; preds = %9
  br label %12, !dbg !576

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !573
  unreachable, !dbg !573

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !577
  %14 = icmp ne i32 %13, 0, !dbg !577
  br i1 %14, label %15, label %17, !dbg !577

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !580

16:                                               ; preds = %15
  br label %18, !dbg !580

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.8, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !577
  unreachable, !dbg !577

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 4, !dbg !581
  %20 = load ptr, ptr %4, align 4, !dbg !582
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !583
  store ptr %19, ptr %21, align 4, !dbg !584
  %22 = load i32, ptr %6, align 4, !dbg !585
  %23 = load ptr, ptr %4, align 4, !dbg !586
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !587
  store i32 %22, ptr %24, align 4, !dbg !588
  %25 = load ptr, ptr %4, align 4, !dbg !589
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !590
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !591
  %27 = load ptr, ptr %4, align 4, !dbg !592
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !593
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !594
  %29 = load ptr, ptr %4, align 4, !dbg !595
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !596
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !597
  %31 = load ptr, ptr %4, align 4, !dbg !598
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !599
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !600
  ret void, !dbg !601
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !602 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !603, !DIExpression(), !604)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !605, !srcloc !606
    #dbg_declare(ptr %3, !607, !DIExpression(), !608)
  %5 = load ptr, ptr %2, align 4, !dbg !609
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !610
  %7 = load atomic i32, ptr %6 seq_cst, align 4, !dbg !611
  store i32 %7, ptr %4, align 4, !dbg !611
  %8 = load i32, ptr %4, align 4, !dbg !611
  store i32 %8, ptr %3, align 4, !dbg !608
  call void asm sideeffect "", "~{memory}"() #5, !dbg !612, !srcloc !613
  %9 = load i32, ptr %3, align 4, !dbg !614
  ret i32 %9, !dbg !615
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !616 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !617, !DIExpression(), !618)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !619, !srcloc !620
    #dbg_declare(ptr %3, !621, !DIExpression(), !622)
  %5 = load ptr, ptr %2, align 4, !dbg !623
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !624
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !625
  store i32 %7, ptr %4, align 4, !dbg !625
  %8 = load i32, ptr %4, align 4, !dbg !625
  store i32 %8, ptr %3, align 4, !dbg !622
  call void asm sideeffect "", "~{memory}"() #5, !dbg !626, !srcloc !627
  %9 = load i32, ptr %3, align 4, !dbg !628
  ret i32 %9, !dbg !629
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !630 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !633, !DIExpression(), !634)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !635, !DIExpression(), !636)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !637, !DIExpression(), !638)
    #dbg_declare(ptr %7, !639, !DIExpression(), !640)
  %10 = load i32, ptr %5, align 4, !dbg !641
  store i32 %10, ptr %7, align 4, !dbg !640
  call void asm sideeffect "", "~{memory}"() #5, !dbg !642, !srcloc !643
  %11 = load ptr, ptr %4, align 4, !dbg !644
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !645
  %13 = load i32, ptr %6, align 4, !dbg !646
  store i32 %13, ptr %8, align 4, !dbg !647
  %14 = load i32, ptr %7, align 4, !dbg !647
  %15 = load i32, ptr %8, align 4, !dbg !647
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !647
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !647
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !647
  br i1 %18, label %20, label %19, !dbg !647

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !647
  br label %20, !dbg !647

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !647
  store i8 %21, ptr %9, align 1, !dbg !647
  %22 = load i8, ptr %9, align 1, !dbg !647
  %23 = trunc i8 %22 to i1, !dbg !647
  call void asm sideeffect "", "~{memory}"() #5, !dbg !648, !srcloc !649
  %24 = load i32, ptr %7, align 4, !dbg !650
  ret i32 %24, !dbg !651
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !652 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !655, !DIExpression(), !656)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !657, !DIExpression(), !658)
    #dbg_declare(ptr %5, !659, !DIExpression(), !660)
  %8 = load i32, ptr %4, align 4, !dbg !661
  store i32 %8, ptr %5, align 4, !dbg !660
    #dbg_declare(ptr %6, !662, !DIExpression(), !663)
  store i32 0, ptr %6, align 4, !dbg !663
    #dbg_declare(ptr %7, !664, !DIExpression(), !666)
  store i32 0, ptr %7, align 4, !dbg !666
  br label %9, !dbg !666

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !667
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !667
  store i32 %11, ptr %6, align 4, !dbg !667
  %12 = load i32, ptr %4, align 4, !dbg !667
  %13 = icmp ne i32 %11, %12, !dbg !667
  %14 = zext i1 %13 to i32, !dbg !667
  store i32 %14, ptr %7, align 4, !dbg !667
  %15 = load i32, ptr %7, align 4, !dbg !667
  %16 = icmp ne i32 %15, 0, !dbg !666
  br i1 %16, label %17, label %21, !dbg !666

17:                                               ; preds = %9
  br label %18, !dbg !669

18:                                               ; preds = %17
  br label %19, !dbg !671

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !673
  store i32 %20, ptr %5, align 4, !dbg !674
  br label %9, !dbg !667, !llvm.loop !675

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !677
  ret i32 %22, !dbg !678
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !679 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !682, !DIExpression(), !683)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !684, !DIExpression(), !685)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !686, !srcloc !687
  %6 = load ptr, ptr %3, align 4, !dbg !688
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !689
  %8 = load i32, ptr %4, align 4, !dbg !690
  store i32 %8, ptr %5, align 4, !dbg !691
  %9 = load i32, ptr %5, align 4, !dbg !691
  store atomic i32 %9, ptr %7 release, align 4, !dbg !691
  call void asm sideeffect "", "~{memory}"() #5, !dbg !692, !srcloc !693
  ret void, !dbg !694
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !695 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !696, !DIExpression(), !697)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !698, !DIExpression(), !699)
    #dbg_declare(ptr %5, !700, !DIExpression(), !701)
  %8 = load i32, ptr %4, align 4, !dbg !702
  store i32 %8, ptr %5, align 4, !dbg !701
    #dbg_declare(ptr %6, !703, !DIExpression(), !704)
  store i32 0, ptr %6, align 4, !dbg !704
    #dbg_declare(ptr %7, !705, !DIExpression(), !707)
  store i32 0, ptr %7, align 4, !dbg !707
  br label %9, !dbg !707

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !708
  %11 = call i32 @vatomic32_read_rlx(ptr noundef %10), !dbg !708
  store i32 %11, ptr %6, align 4, !dbg !708
  %12 = load i32, ptr %4, align 4, !dbg !708
  %13 = icmp ne i32 %11, %12, !dbg !708
  %14 = zext i1 %13 to i32, !dbg !708
  store i32 %14, ptr %7, align 4, !dbg !708
  %15 = load i32, ptr %7, align 4, !dbg !708
  %16 = icmp ne i32 %15, 0, !dbg !707
  br i1 %16, label %17, label %21, !dbg !707

17:                                               ; preds = %9
  br label %18, !dbg !710

18:                                               ; preds = %17
  br label %19, !dbg !712

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !714
  store i32 %20, ptr %5, align 4, !dbg !715
  br label %9, !dbg !708, !llvm.loop !716

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !718
  ret i32 %22, !dbg !719
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !720 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !723, !DIExpression(), !724)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !725, !DIExpression(), !726)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !727, !srcloc !728
    #dbg_declare(ptr %5, !729, !DIExpression(), !730)
  %8 = load ptr, ptr %3, align 4, !dbg !731
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !732
  %10 = load i32, ptr %4, align 4, !dbg !733
  store i32 %10, ptr %6, align 4, !dbg !734
  %11 = load i32, ptr %6, align 4, !dbg !734
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !734
  store i32 %12, ptr %7, align 4, !dbg !734
  %13 = load i32, ptr %7, align 4, !dbg !734
  store i32 %13, ptr %5, align 4, !dbg !730
  call void asm sideeffect "", "~{memory}"() #5, !dbg !735, !srcloc !736
  %14 = load i32, ptr %5, align 4, !dbg !737
  ret i32 %14, !dbg !738
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !739 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !740, !DIExpression(), !741)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !742, !DIExpression(), !743)
  %5 = load ptr, ptr %3, align 4, !dbg !744
  %6 = load i32, ptr %4, align 4, !dbg !745
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !746
  ret void, !dbg !747
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !748 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !749, !DIExpression(), !750)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !751, !DIExpression(), !752)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !753, !srcloc !754
  %6 = load ptr, ptr %3, align 4, !dbg !755
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !756
  %8 = load i32, ptr %4, align 4, !dbg !757
  store i32 %8, ptr %5, align 4, !dbg !758
  %9 = load i32, ptr %5, align 4, !dbg !758
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !758
  call void asm sideeffect "", "~{memory}"() #5, !dbg !759, !srcloc !760
  ret void, !dbg !761
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!128, !129, !130, !131, !132, !133, !134}
!llvm.ident = !{!135}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !31, line: 49, type: !97, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !28, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "43cfbe59d7427318501310d352f4747a")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !18, !19, !23}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !17, line: 85, baseType: !7)
!17 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !21)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !22, line: 18, baseType: !7)
!22 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !24)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !25, line: 26, baseType: !26)
!25 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !27, line: 42, baseType: !7)
!27 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!28 = !{!29, !36, !41, !47, !52, !57, !62, !67, !72, !77, !0, !95, !98, !100, !103, !108, !113, !118, !123}
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !31, line: 86, type: !32, isLocal: true, isDefinition: true)
!31 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "43cfbe59d7427318501310d352f4747a")
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 112, elements: !34)
!33 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!34 = !{!35}
!35 = !DISubrange(count: 14)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !31, line: 86, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 416, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 52)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !31, line: 86, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 168, elements: !45)
!44 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !33)
!45 = !{!46}
!46 = !DISubrange(count: 21)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !31, line: 88, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 16)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !31, line: 128, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 136, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 17)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(scope: null, file: !31, line: 128, type: !59, isLocal: true, isDefinition: true)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 120, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 15)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !31, line: 130, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 104, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 13)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !31, line: 134, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 216, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 27)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !31, line: 46, type: !74, isLocal: false, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 128, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 4)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !31, line: 47, type: !79, isLocal: false, isDefinition: true)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !80, line: 40, baseType: !81)
!80 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !80, line: 31, size: 192, elements: !82)
!82 = !{!83, !89, !90, !91, !92, !94}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !81, file: !80, line: 32, baseType: !84, size: 32, align: 32)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !85, line: 35, baseType: !86)
!85 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !85, line: 33, size: 32, align: 32, elements: !87)
!87 = !{!88}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !86, file: !85, line: 34, baseType: !23, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "ptail", scope: !81, file: !80, line: 33, baseType: !84, size: 32, align: 32, offset: 32)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "chead", scope: !81, file: !80, line: 35, baseType: !84, size: 32, align: 32, offset: 64)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "ctail", scope: !81, file: !80, line: 36, baseType: !84, size: 32, align: 32, offset: 96)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !81, file: !80, line: 38, baseType: !93, size: 32, offset: 128)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !81, file: !80, line: 39, baseType: !23, size: 32, offset: 160)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(name: "g_ret", scope: !2, file: !31, line: 50, type: !97, isLocal: false, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 128, elements: !75)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !31, line: 51, type: !84, isLocal: false, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 120, elements: !60)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !105, isLocal: true, isDefinition: true)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 176, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 22)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !110, isLocal: true, isDefinition: true)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 392, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 49)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !80, line: 52, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 488, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 61)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !80, line: 53, type: !120, isLocal: true, isDefinition: true)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 152, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 19)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !80, line: 53, type: !125, isLocal: true, isDefinition: true)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 248, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 31)
!128 = !{i32 7, !"Dwarf Version", i32 5}
!129 = !{i32 2, !"Debug Info Version", i32 3}
!130 = !{i32 1, !"wchar_size", i32 4}
!131 = !{i32 1, !"min_enum_size", i32 4}
!132 = !{i32 8, !"PIC Level", i32 2}
!133 = !{i32 7, !"PIE Level", i32 2}
!134 = !{i32 7, !"frame-pointer", i32 2}
!135 = !{!"Debian clang version 19.1.7 (3+b1)"}
!136 = distinct !DISubprogram(name: "sched_yield", scope: !31, file: !31, line: 24, type: !137, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!137 = !DISubroutineType(types: !138)
!138 = !{!139}
!139 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!140 = !DILocation(line: 26, column: 5, scope: !136)
!141 = distinct !DISubprogram(name: "writer", scope: !31, file: !31, line: 54, type: !142, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!142 = !DISubroutineType(types: !143)
!143 = !{!18, !18}
!144 = !{}
!145 = !DILocalVariable(name: "arg", arg: 1, scope: !141, file: !31, line: 54, type: !18)
!146 = !DILocation(line: 54, column: 14, scope: !141)
!147 = !DILocalVariable(name: "tid", scope: !141, file: !31, line: 56, type: !14)
!148 = !DILocation(line: 56, column: 16, scope: !141)
!149 = !DILocation(line: 56, column: 34, scope: !141)
!150 = !DILocation(line: 56, column: 22, scope: !141)
!151 = !DILocalVariable(name: "xbo", scope: !141, file: !31, line: 58, type: !152)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !153, line: 49, baseType: !154)
!153 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!154 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !153, line: 45, size: 128, elements: !155)
!155 = !{!156, !157, !158, !159}
!156 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !154, file: !153, line: 46, baseType: !23, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !154, file: !153, line: 46, baseType: !23, size: 32, offset: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !154, file: !153, line: 47, baseType: !23, size: 32, offset: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !154, file: !153, line: 48, baseType: !23, size: 32, offset: 96)
!160 = !DILocation(line: 58, column: 11, scope: !141)
!161 = !DILocation(line: 59, column: 5, scope: !141)
!162 = !DILocalVariable(name: "i", scope: !163, file: !31, line: 61, type: !20)
!163 = distinct !DILexicalBlock(scope: !141, file: !31, line: 61, column: 5)
!164 = !DILocation(line: 61, column: 18, scope: !163)
!165 = !DILocation(line: 61, column: 10, scope: !163)
!166 = !DILocation(line: 61, column: 25, scope: !167)
!167 = distinct !DILexicalBlock(scope: !163, file: !31, line: 61, column: 5)
!168 = !DILocation(line: 61, column: 27, scope: !167)
!169 = !DILocation(line: 61, column: 5, scope: !163)
!170 = !DILocalVariable(name: "idx", scope: !171, file: !31, line: 62, type: !20)
!171 = distinct !DILexicalBlock(scope: !167, file: !31, line: 61, column: 42)
!172 = !DILocation(line: 62, column: 17, scope: !171)
!173 = !DILocation(line: 62, column: 23, scope: !171)
!174 = !DILocation(line: 62, column: 27, scope: !171)
!175 = !DILocation(line: 62, column: 38, scope: !171)
!176 = !DILocation(line: 62, column: 36, scope: !171)
!177 = !DILocation(line: 63, column: 23, scope: !171)
!178 = !DILocation(line: 63, column: 27, scope: !171)
!179 = !DILocation(line: 63, column: 42, scope: !171)
!180 = !DILocation(line: 63, column: 40, scope: !171)
!181 = !DILocation(line: 63, column: 44, scope: !171)
!182 = !DILocation(line: 63, column: 15, scope: !171)
!183 = !DILocation(line: 63, column: 9, scope: !171)
!184 = !DILocation(line: 63, column: 21, scope: !171)
!185 = !DILocation(line: 64, column: 9, scope: !171)
!186 = !DILocation(line: 64, column: 50, scope: !171)
!187 = !DILocation(line: 64, column: 44, scope: !171)
!188 = !DILocation(line: 64, column: 16, scope: !171)
!189 = !DILocation(line: 64, column: 56, scope: !171)
!190 = !DILocation(line: 66, column: 13, scope: !191)
!191 = distinct !DILexicalBlock(scope: !171, file: !31, line: 64, column: 77)
!192 = distinct !{!192, !185, !193, !194}
!193 = !DILocation(line: 67, column: 9, scope: !171)
!194 = !{!"llvm.loop.mustprogress"}
!195 = !DILocation(line: 68, column: 9, scope: !171)
!196 = !DILocation(line: 69, column: 5, scope: !171)
!197 = !DILocation(line: 61, column: 38, scope: !167)
!198 = !DILocation(line: 61, column: 5, scope: !167)
!199 = distinct !{!199, !169, !200, !194}
!200 = !DILocation(line: 69, column: 5, scope: !163)
!201 = !DILocation(line: 70, column: 5, scope: !141)
!202 = distinct !DISubprogram(name: "xbo_init", scope: !153, file: !153, line: 65, type: !203, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !205, !23, !23, !23}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 32)
!206 = !DILocalVariable(name: "xbo", arg: 1, scope: !202, file: !153, line: 65, type: !205)
!207 = !DILocation(line: 65, column: 17, scope: !202)
!208 = !DILocalVariable(name: "min", arg: 2, scope: !202, file: !153, line: 65, type: !23)
!209 = !DILocation(line: 65, column: 32, scope: !202)
!210 = !DILocalVariable(name: "max", arg: 3, scope: !202, file: !153, line: 65, type: !23)
!211 = !DILocation(line: 65, column: 47, scope: !202)
!212 = !DILocalVariable(name: "factor", arg: 4, scope: !202, file: !153, line: 65, type: !23)
!213 = !DILocation(line: 65, column: 62, scope: !202)
!214 = !DILocation(line: 72, column: 1, scope: !202)
!215 = distinct !DISubprogram(name: "bounded_mpmc_enq", scope: !80, file: !80, line: 75, type: !216, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!216 = !DISubroutineType(types: !217)
!217 = !{!218, !219, !18}
!218 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!219 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!220 = !DILocalVariable(name: "q", arg: 1, scope: !215, file: !80, line: 75, type: !219)
!221 = !DILocation(line: 75, column: 34, scope: !215)
!222 = !DILocalVariable(name: "v", arg: 2, scope: !215, file: !80, line: 75, type: !18)
!223 = !DILocation(line: 75, column: 43, scope: !215)
!224 = !DILocalVariable(name: "curr", scope: !215, file: !80, line: 77, type: !23)
!225 = !DILocation(line: 77, column: 15, scope: !215)
!226 = !DILocalVariable(name: "next", scope: !215, file: !80, line: 77, type: !23)
!227 = !DILocation(line: 77, column: 21, scope: !215)
!228 = !DILocation(line: 80, column: 32, scope: !215)
!229 = !DILocation(line: 80, column: 35, scope: !215)
!230 = !DILocation(line: 80, column: 12, scope: !215)
!231 = !DILocation(line: 80, column: 10, scope: !215)
!232 = !DILocation(line: 81, column: 9, scope: !233)
!233 = distinct !DILexicalBlock(scope: !215, file: !80, line: 81, column: 9)
!234 = !DILocation(line: 81, column: 36, scope: !233)
!235 = !DILocation(line: 81, column: 39, scope: !233)
!236 = !DILocation(line: 81, column: 16, scope: !233)
!237 = !DILocation(line: 81, column: 14, scope: !233)
!238 = !DILocation(line: 81, column: 49, scope: !233)
!239 = !DILocation(line: 81, column: 52, scope: !233)
!240 = !DILocation(line: 81, column: 46, scope: !233)
!241 = !DILocation(line: 81, column: 9, scope: !215)
!242 = !DILocation(line: 82, column: 9, scope: !243)
!243 = distinct !DILexicalBlock(scope: !233, file: !80, line: 81, column: 58)
!244 = !DILocation(line: 84, column: 12, scope: !215)
!245 = !DILocation(line: 84, column: 17, scope: !215)
!246 = !DILocation(line: 84, column: 10, scope: !215)
!247 = !DILocation(line: 85, column: 32, scope: !248)
!248 = distinct !DILexicalBlock(scope: !215, file: !80, line: 85, column: 9)
!249 = !DILocation(line: 85, column: 35, scope: !248)
!250 = !DILocation(line: 85, column: 42, scope: !248)
!251 = !DILocation(line: 85, column: 48, scope: !248)
!252 = !DILocation(line: 85, column: 9, scope: !248)
!253 = !DILocation(line: 85, column: 57, scope: !248)
!254 = !DILocation(line: 85, column: 54, scope: !248)
!255 = !DILocation(line: 85, column: 9, scope: !215)
!256 = !DILocation(line: 86, column: 9, scope: !257)
!257 = distinct !DILexicalBlock(scope: !248, file: !80, line: 85, column: 63)
!258 = !DILocation(line: 89, column: 30, scope: !215)
!259 = !DILocation(line: 89, column: 5, scope: !215)
!260 = !DILocation(line: 89, column: 8, scope: !215)
!261 = !DILocation(line: 89, column: 12, scope: !215)
!262 = !DILocation(line: 89, column: 19, scope: !215)
!263 = !DILocation(line: 89, column: 22, scope: !215)
!264 = !DILocation(line: 89, column: 17, scope: !215)
!265 = !DILocation(line: 89, column: 28, scope: !215)
!266 = !DILocation(line: 92, column: 29, scope: !215)
!267 = !DILocation(line: 92, column: 32, scope: !215)
!268 = !DILocation(line: 92, column: 39, scope: !215)
!269 = !DILocation(line: 92, column: 5, scope: !215)
!270 = !DILocation(line: 93, column: 26, scope: !215)
!271 = !DILocation(line: 93, column: 29, scope: !215)
!272 = !DILocation(line: 93, column: 36, scope: !215)
!273 = !DILocation(line: 93, column: 5, scope: !215)
!274 = !DILocation(line: 95, column: 5, scope: !215)
!275 = !DILocation(line: 96, column: 1, scope: !215)
!276 = distinct !DISubprogram(name: "verification_ignore", scope: !277, file: !277, line: 107, type: !278, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!277 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!278 = !DISubroutineType(types: !279)
!279 = !{null}
!280 = !DILocation(line: 109, column: 5, scope: !276)
!281 = !DILocation(line: 110, column: 1, scope: !276)
!282 = distinct !DISubprogram(name: "xbo_reset", scope: !153, file: !153, line: 106, type: !283, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!283 = !DISubroutineType(types: !284)
!284 = !{null, !205}
!285 = !DILocalVariable(name: "xbo", arg: 1, scope: !282, file: !153, line: 106, type: !205)
!286 = !DILocation(line: 106, column: 18, scope: !282)
!287 = !DILocation(line: 111, column: 1, scope: !282)
!288 = distinct !DISubprogram(name: "reader", scope: !31, file: !31, line: 74, type: !142, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!289 = !DILocalVariable(name: "arg", arg: 1, scope: !288, file: !31, line: 74, type: !18)
!290 = !DILocation(line: 74, column: 14, scope: !288)
!291 = !DILocalVariable(name: "tid", scope: !288, file: !31, line: 76, type: !14)
!292 = !DILocation(line: 76, column: 16, scope: !288)
!293 = !DILocation(line: 76, column: 34, scope: !288)
!294 = !DILocation(line: 76, column: 22, scope: !288)
!295 = !DILocation(line: 77, column: 5, scope: !288)
!296 = !DILocation(line: 77, column: 5, scope: !297)
!297 = distinct !DILexicalBlock(scope: !288, file: !31, line: 77, column: 5)
!298 = !DILocation(line: 77, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !297, file: !31, line: 77, column: 5)
!300 = !DILocation(line: 77, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !299, file: !31, line: 77, column: 5)
!302 = !DILocalVariable(name: "xbo", scope: !288, file: !31, line: 79, type: !152)
!303 = !DILocation(line: 79, column: 11, scope: !288)
!304 = !DILocation(line: 80, column: 5, scope: !288)
!305 = !DILocation(line: 82, column: 5, scope: !288)
!306 = !DILocalVariable(name: "r", scope: !307, file: !31, line: 83, type: !18)
!307 = distinct !DILexicalBlock(scope: !288, file: !31, line: 82, column: 8)
!308 = !DILocation(line: 83, column: 15, scope: !307)
!309 = !DILocation(line: 84, column: 13, scope: !310)
!310 = distinct !DILexicalBlock(scope: !307, file: !31, line: 84, column: 13)
!311 = !DILocation(line: 84, column: 44, scope: !310)
!312 = !DILocation(line: 84, column: 13, scope: !307)
!313 = !DILocalVariable(name: "idx", scope: !314, file: !31, line: 85, type: !23)
!314 = distinct !DILexicalBlock(scope: !310, file: !31, line: 84, column: 65)
!315 = !DILocation(line: 85, column: 23, scope: !314)
!316 = !DILocation(line: 85, column: 29, scope: !314)
!317 = !DILocation(line: 86, column: 13, scope: !318)
!318 = distinct !DILexicalBlock(scope: !319, file: !31, line: 86, column: 13)
!319 = distinct !DILexicalBlock(scope: !314, file: !31, line: 86, column: 13)
!320 = !DILocation(line: 86, column: 13, scope: !319)
!321 = !DILocation(line: 87, column: 38, scope: !314)
!322 = !DILocation(line: 87, column: 26, scope: !314)
!323 = !DILocation(line: 87, column: 19, scope: !314)
!324 = !DILocation(line: 87, column: 13, scope: !314)
!325 = !DILocation(line: 87, column: 24, scope: !314)
!326 = !DILocation(line: 88, column: 13, scope: !327)
!327 = distinct !DILexicalBlock(scope: !328, file: !31, line: 88, column: 13)
!328 = distinct !DILexicalBlock(scope: !314, file: !31, line: 88, column: 13)
!329 = !DILocation(line: 88, column: 13, scope: !328)
!330 = !DILocation(line: 89, column: 9, scope: !314)
!331 = !DILocation(line: 91, column: 13, scope: !332)
!332 = distinct !DILexicalBlock(scope: !310, file: !31, line: 89, column: 16)
!333 = !DILocation(line: 93, column: 9, scope: !307)
!334 = !DILocation(line: 94, column: 5, scope: !307)
!335 = !DILocation(line: 94, column: 14, scope: !288)
!336 = !DILocation(line: 94, column: 42, scope: !288)
!337 = distinct !{!337, !305, !338, !194}
!338 = !DILocation(line: 94, column: 57, scope: !288)
!339 = !DILocation(line: 96, column: 5, scope: !288)
!340 = distinct !DISubprogram(name: "bounded_mpmc_deq", scope: !80, file: !80, line: 111, type: !341, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!341 = !DISubroutineType(types: !342)
!342 = !{!218, !219, !93}
!343 = !DILocalVariable(name: "q", arg: 1, scope: !340, file: !80, line: 111, type: !219)
!344 = !DILocation(line: 111, column: 34, scope: !340)
!345 = !DILocalVariable(name: "v", arg: 2, scope: !340, file: !80, line: 111, type: !93)
!346 = !DILocation(line: 111, column: 44, scope: !340)
!347 = !DILocalVariable(name: "curr", scope: !340, file: !80, line: 113, type: !23)
!348 = !DILocation(line: 113, column: 15, scope: !340)
!349 = !DILocalVariable(name: "next", scope: !340, file: !80, line: 113, type: !23)
!350 = !DILocation(line: 113, column: 21, scope: !340)
!351 = !DILocation(line: 116, column: 32, scope: !340)
!352 = !DILocation(line: 116, column: 35, scope: !340)
!353 = !DILocation(line: 116, column: 12, scope: !340)
!354 = !DILocation(line: 116, column: 10, scope: !340)
!355 = !DILocation(line: 117, column: 12, scope: !340)
!356 = !DILocation(line: 117, column: 17, scope: !340)
!357 = !DILocation(line: 117, column: 10, scope: !340)
!358 = !DILocation(line: 118, column: 9, scope: !359)
!359 = distinct !DILexicalBlock(scope: !340, file: !80, line: 118, column: 9)
!360 = !DILocation(line: 118, column: 37, scope: !359)
!361 = !DILocation(line: 118, column: 40, scope: !359)
!362 = !DILocation(line: 118, column: 17, scope: !359)
!363 = !DILocation(line: 118, column: 14, scope: !359)
!364 = !DILocation(line: 118, column: 9, scope: !340)
!365 = !DILocation(line: 119, column: 9, scope: !366)
!366 = distinct !DILexicalBlock(scope: !359, file: !80, line: 118, column: 48)
!367 = !DILocation(line: 121, column: 32, scope: !368)
!368 = distinct !DILexicalBlock(scope: !340, file: !80, line: 121, column: 9)
!369 = !DILocation(line: 121, column: 35, scope: !368)
!370 = !DILocation(line: 121, column: 42, scope: !368)
!371 = !DILocation(line: 121, column: 48, scope: !368)
!372 = !DILocation(line: 121, column: 9, scope: !368)
!373 = !DILocation(line: 121, column: 57, scope: !368)
!374 = !DILocation(line: 121, column: 54, scope: !368)
!375 = !DILocation(line: 121, column: 9, scope: !340)
!376 = !DILocation(line: 122, column: 9, scope: !377)
!377 = distinct !DILexicalBlock(scope: !368, file: !80, line: 121, column: 63)
!378 = !DILocation(line: 125, column: 10, scope: !340)
!379 = !DILocation(line: 125, column: 13, scope: !340)
!380 = !DILocation(line: 125, column: 17, scope: !340)
!381 = !DILocation(line: 125, column: 24, scope: !340)
!382 = !DILocation(line: 125, column: 27, scope: !340)
!383 = !DILocation(line: 125, column: 22, scope: !340)
!384 = !DILocation(line: 125, column: 6, scope: !340)
!385 = !DILocation(line: 125, column: 8, scope: !340)
!386 = !DILocation(line: 128, column: 29, scope: !340)
!387 = !DILocation(line: 128, column: 32, scope: !340)
!388 = !DILocation(line: 128, column: 39, scope: !340)
!389 = !DILocation(line: 128, column: 5, scope: !340)
!390 = !DILocation(line: 129, column: 26, scope: !340)
!391 = !DILocation(line: 129, column: 29, scope: !340)
!392 = !DILocation(line: 129, column: 36, scope: !340)
!393 = !DILocation(line: 129, column: 5, scope: !340)
!394 = !DILocation(line: 131, column: 5, scope: !340)
!395 = !DILocation(line: 132, column: 1, scope: !340)
!396 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !397, file: !397, line: 2517, type: !398, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!397 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!398 = !DISubroutineType(types: !399)
!399 = !{!23, !400}
!400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!401 = !DILocalVariable(name: "a", arg: 1, scope: !396, file: !397, line: 2517, type: !400)
!402 = !DILocation(line: 2517, column: 36, scope: !396)
!403 = !DILocation(line: 2519, column: 34, scope: !396)
!404 = !DILocation(line: 2519, column: 12, scope: !396)
!405 = !DILocation(line: 2519, column: 5, scope: !396)
!406 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !407, file: !407, line: 193, type: !408, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!407 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!408 = !DISubroutineType(types: !409)
!409 = !{!23, !410}
!410 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !411, size: 32)
!411 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !84)
!412 = !DILocalVariable(name: "a", arg: 1, scope: !406, file: !407, line: 193, type: !410)
!413 = !DILocation(line: 193, column: 39, scope: !406)
!414 = !DILocation(line: 195, column: 5, scope: !406)
!415 = !{i64 2148175683}
!416 = !DILocalVariable(name: "tmp", scope: !406, file: !407, line: 196, type: !23)
!417 = !DILocation(line: 196, column: 15, scope: !406)
!418 = !DILocation(line: 196, column: 49, scope: !406)
!419 = !DILocation(line: 196, column: 52, scope: !406)
!420 = !DILocation(line: 196, column: 32, scope: !406)
!421 = !DILocation(line: 197, column: 5, scope: !406)
!422 = !{i64 2148175723}
!423 = !DILocation(line: 198, column: 12, scope: !406)
!424 = !DILocation(line: 198, column: 5, scope: !406)
!425 = distinct !DISubprogram(name: "main", scope: !31, file: !31, line: 100, type: !137, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!426 = !DILocation(line: 102, column: 5, scope: !425)
!427 = !DILocalVariable(name: "t", scope: !425, file: !31, line: 104, type: !428)
!428 = !DICompositeType(tag: DW_TAG_array_type, baseType: !429, size: 128, elements: !75)
!429 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !430, line: 27, baseType: !431)
!430 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!431 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!432 = !DILocation(line: 104, column: 15, scope: !425)
!433 = !DILocalVariable(name: "i", scope: !434, file: !31, line: 106, type: !14)
!434 = distinct !DILexicalBlock(scope: !425, file: !31, line: 106, column: 5)
!435 = !DILocation(line: 106, column: 21, scope: !434)
!436 = !DILocation(line: 106, column: 10, scope: !434)
!437 = !DILocation(line: 106, column: 28, scope: !438)
!438 = distinct !DILexicalBlock(scope: !434, file: !31, line: 106, column: 5)
!439 = !DILocation(line: 106, column: 30, scope: !438)
!440 = !DILocation(line: 106, column: 5, scope: !434)
!441 = !DILocation(line: 107, column: 33, scope: !442)
!442 = distinct !DILexicalBlock(scope: !438, file: !31, line: 106, column: 47)
!443 = !DILocation(line: 107, column: 31, scope: !442)
!444 = !DILocation(line: 107, column: 56, scope: !442)
!445 = !DILocation(line: 107, column: 48, scope: !442)
!446 = !DILocation(line: 107, column: 15, scope: !442)
!447 = !DILocation(line: 108, column: 5, scope: !442)
!448 = !DILocation(line: 106, column: 43, scope: !438)
!449 = !DILocation(line: 106, column: 5, scope: !438)
!450 = distinct !{!450, !440, !451, !194}
!451 = !DILocation(line: 108, column: 5, scope: !434)
!452 = !DILocalVariable(name: "i", scope: !453, file: !31, line: 109, type: !14)
!453 = distinct !DILexicalBlock(scope: !425, file: !31, line: 109, column: 5)
!454 = !DILocation(line: 109, column: 21, scope: !453)
!455 = !DILocation(line: 109, column: 10, scope: !453)
!456 = !DILocation(line: 109, column: 28, scope: !457)
!457 = distinct !DILexicalBlock(scope: !453, file: !31, line: 109, column: 5)
!458 = !DILocation(line: 109, column: 30, scope: !457)
!459 = !DILocation(line: 109, column: 5, scope: !453)
!460 = !DILocation(line: 110, column: 44, scope: !461)
!461 = distinct !DILexicalBlock(scope: !457, file: !31, line: 109, column: 47)
!462 = !DILocation(line: 110, column: 42, scope: !461)
!463 = !DILocation(line: 110, column: 31, scope: !461)
!464 = !DILocation(line: 110, column: 67, scope: !461)
!465 = !DILocation(line: 110, column: 59, scope: !461)
!466 = !DILocation(line: 110, column: 15, scope: !461)
!467 = !DILocation(line: 111, column: 5, scope: !461)
!468 = !DILocation(line: 109, column: 43, scope: !457)
!469 = !DILocation(line: 109, column: 5, scope: !457)
!470 = distinct !{!470, !459, !471, !194}
!471 = !DILocation(line: 111, column: 5, scope: !453)
!472 = !DILocalVariable(name: "i", scope: !473, file: !31, line: 113, type: !14)
!473 = distinct !DILexicalBlock(scope: !425, file: !31, line: 113, column: 5)
!474 = !DILocation(line: 113, column: 21, scope: !473)
!475 = !DILocation(line: 113, column: 10, scope: !473)
!476 = !DILocation(line: 113, column: 28, scope: !477)
!477 = distinct !DILexicalBlock(scope: !473, file: !31, line: 113, column: 5)
!478 = !DILocation(line: 113, column: 30, scope: !477)
!479 = !DILocation(line: 113, column: 5, scope: !473)
!480 = !DILocation(line: 114, column: 30, scope: !481)
!481 = distinct !DILexicalBlock(scope: !477, file: !31, line: 113, column: 47)
!482 = !DILocation(line: 114, column: 28, scope: !481)
!483 = !DILocation(line: 114, column: 15, scope: !481)
!484 = !DILocation(line: 115, column: 5, scope: !481)
!485 = !DILocation(line: 113, column: 43, scope: !477)
!486 = !DILocation(line: 113, column: 5, scope: !477)
!487 = distinct !{!487, !479, !488, !194}
!488 = !DILocation(line: 115, column: 5, scope: !473)
!489 = !DILocalVariable(name: "found", scope: !425, file: !31, line: 118, type: !139)
!490 = !DILocation(line: 118, column: 9, scope: !425)
!491 = !DILocalVariable(name: "i", scope: !492, file: !31, line: 119, type: !139)
!492 = distinct !DILexicalBlock(scope: !425, file: !31, line: 119, column: 5)
!493 = !DILocation(line: 119, column: 14, scope: !492)
!494 = !DILocation(line: 119, column: 10, scope: !492)
!495 = !DILocation(line: 119, column: 21, scope: !496)
!496 = distinct !DILexicalBlock(scope: !492, file: !31, line: 119, column: 5)
!497 = !DILocation(line: 119, column: 23, scope: !496)
!498 = !DILocation(line: 119, column: 5, scope: !492)
!499 = !DILocalVariable(name: "j", scope: !500, file: !31, line: 120, type: !139)
!500 = distinct !DILexicalBlock(scope: !501, file: !31, line: 120, column: 9)
!501 = distinct !DILexicalBlock(scope: !496, file: !31, line: 119, column: 44)
!502 = !DILocation(line: 120, column: 18, scope: !500)
!503 = !DILocation(line: 120, column: 14, scope: !500)
!504 = !DILocation(line: 120, column: 25, scope: !505)
!505 = distinct !DILexicalBlock(scope: !500, file: !31, line: 120, column: 9)
!506 = !DILocation(line: 120, column: 27, scope: !505)
!507 = !DILocation(line: 120, column: 9, scope: !500)
!508 = !DILocation(line: 121, column: 23, scope: !509)
!509 = distinct !DILexicalBlock(scope: !510, file: !31, line: 121, column: 17)
!510 = distinct !DILexicalBlock(scope: !505, file: !31, line: 120, column: 48)
!511 = !DILocation(line: 121, column: 17, scope: !509)
!512 = !DILocation(line: 121, column: 35, scope: !509)
!513 = !DILocation(line: 121, column: 29, scope: !509)
!514 = !DILocation(line: 121, column: 26, scope: !509)
!515 = !DILocation(line: 121, column: 17, scope: !510)
!516 = !DILocation(line: 122, column: 23, scope: !517)
!517 = distinct !DILexicalBlock(scope: !509, file: !31, line: 121, column: 39)
!518 = !DILocation(line: 122, column: 17, scope: !517)
!519 = !DILocation(line: 122, column: 26, scope: !517)
!520 = !DILocation(line: 123, column: 22, scope: !517)
!521 = !DILocation(line: 124, column: 17, scope: !517)
!522 = !DILocation(line: 126, column: 9, scope: !510)
!523 = !DILocation(line: 120, column: 44, scope: !505)
!524 = !DILocation(line: 120, column: 9, scope: !505)
!525 = distinct !{!525, !507, !526, !194}
!526 = !DILocation(line: 126, column: 9, scope: !500)
!527 = !DILocation(line: 127, column: 5, scope: !501)
!528 = !DILocation(line: 119, column: 40, scope: !496)
!529 = !DILocation(line: 119, column: 5, scope: !496)
!530 = distinct !{!530, !498, !531, !194}
!531 = !DILocation(line: 127, column: 5, scope: !492)
!532 = !DILocation(line: 128, column: 5, scope: !533)
!533 = distinct !DILexicalBlock(scope: !534, file: !31, line: 128, column: 5)
!534 = distinct !DILexicalBlock(scope: !425, file: !31, line: 128, column: 5)
!535 = !DILocation(line: 128, column: 5, scope: !534)
!536 = !DILocalVariable(name: "x", scope: !425, file: !31, line: 129, type: !23)
!537 = !DILocation(line: 129, column: 15, scope: !425)
!538 = !DILocation(line: 129, column: 19, scope: !425)
!539 = !DILocation(line: 130, column: 5, scope: !540)
!540 = distinct !DILexicalBlock(scope: !541, file: !31, line: 130, column: 5)
!541 = distinct !DILexicalBlock(scope: !425, file: !31, line: 130, column: 5)
!542 = !DILocation(line: 130, column: 5, scope: !541)
!543 = !DILocalVariable(name: "r", scope: !425, file: !31, line: 132, type: !18)
!544 = !DILocation(line: 132, column: 11, scope: !425)
!545 = !DILocalVariable(name: "ret", scope: !425, file: !31, line: 133, type: !218)
!546 = !DILocation(line: 133, column: 19, scope: !425)
!547 = !DILocation(line: 133, column: 25, scope: !425)
!548 = !DILocation(line: 134, column: 5, scope: !549)
!549 = distinct !DILexicalBlock(scope: !550, file: !31, line: 134, column: 5)
!550 = distinct !DILexicalBlock(scope: !425, file: !31, line: 134, column: 5)
!551 = !DILocation(line: 134, column: 5, scope: !550)
!552 = !DILocation(line: 136, column: 5, scope: !425)
!553 = !DILocation(line: 136, column: 5, scope: !554)
!554 = distinct !DILexicalBlock(scope: !425, file: !31, line: 136, column: 5)
!555 = !DILocation(line: 136, column: 5, scope: !556)
!556 = distinct !DILexicalBlock(scope: !554, file: !31, line: 136, column: 5)
!557 = !DILocation(line: 136, column: 5, scope: !558)
!558 = distinct !DILexicalBlock(scope: !556, file: !31, line: 136, column: 5)
!559 = !DILocation(line: 136, column: 5, scope: !560)
!560 = distinct !DILexicalBlock(scope: !558, file: !31, line: 136, column: 5)
!561 = !DILocation(line: 136, column: 5, scope: !562)
!562 = distinct !DILexicalBlock(scope: !560, file: !31, line: 136, column: 5)
!563 = !DILocation(line: 138, column: 5, scope: !425)
!564 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !80, file: !80, line: 50, type: !565, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !219, !93, !23}
!567 = !DILocalVariable(name: "q", arg: 1, scope: !564, file: !80, line: 50, type: !219)
!568 = !DILocation(line: 50, column: 35, scope: !564)
!569 = !DILocalVariable(name: "b", arg: 2, scope: !564, file: !80, line: 50, type: !93)
!570 = !DILocation(line: 50, column: 45, scope: !564)
!571 = !DILocalVariable(name: "s", arg: 3, scope: !564, file: !80, line: 50, type: !23)
!572 = !DILocation(line: 50, column: 58, scope: !564)
!573 = !DILocation(line: 52, column: 5, scope: !574)
!574 = distinct !DILexicalBlock(scope: !575, file: !80, line: 52, column: 5)
!575 = distinct !DILexicalBlock(scope: !564, file: !80, line: 52, column: 5)
!576 = !DILocation(line: 52, column: 5, scope: !575)
!577 = !DILocation(line: 53, column: 5, scope: !578)
!578 = distinct !DILexicalBlock(scope: !579, file: !80, line: 53, column: 5)
!579 = distinct !DILexicalBlock(scope: !564, file: !80, line: 53, column: 5)
!580 = !DILocation(line: 53, column: 5, scope: !579)
!581 = !DILocation(line: 55, column: 15, scope: !564)
!582 = !DILocation(line: 55, column: 5, scope: !564)
!583 = !DILocation(line: 55, column: 8, scope: !564)
!584 = !DILocation(line: 55, column: 13, scope: !564)
!585 = !DILocation(line: 56, column: 15, scope: !564)
!586 = !DILocation(line: 56, column: 5, scope: !564)
!587 = !DILocation(line: 56, column: 8, scope: !564)
!588 = !DILocation(line: 56, column: 13, scope: !564)
!589 = !DILocation(line: 57, column: 21, scope: !564)
!590 = !DILocation(line: 57, column: 24, scope: !564)
!591 = !DILocation(line: 57, column: 5, scope: !564)
!592 = !DILocation(line: 58, column: 21, scope: !564)
!593 = !DILocation(line: 58, column: 24, scope: !564)
!594 = !DILocation(line: 58, column: 5, scope: !564)
!595 = !DILocation(line: 59, column: 21, scope: !564)
!596 = !DILocation(line: 59, column: 24, scope: !564)
!597 = !DILocation(line: 59, column: 5, scope: !564)
!598 = !DILocation(line: 60, column: 21, scope: !564)
!599 = !DILocation(line: 60, column: 24, scope: !564)
!600 = !DILocation(line: 60, column: 5, scope: !564)
!601 = !DILocation(line: 61, column: 1, scope: !564)
!602 = distinct !DISubprogram(name: "vatomic32_read", scope: !407, file: !407, line: 165, type: !408, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!603 = !DILocalVariable(name: "a", arg: 1, scope: !602, file: !407, line: 165, type: !410)
!604 = !DILocation(line: 165, column: 35, scope: !602)
!605 = !DILocation(line: 167, column: 5, scope: !602)
!606 = !{i64 2148175527}
!607 = !DILocalVariable(name: "tmp", scope: !602, file: !407, line: 168, type: !23)
!608 = !DILocation(line: 168, column: 15, scope: !602)
!609 = !DILocation(line: 168, column: 49, scope: !602)
!610 = !DILocation(line: 168, column: 52, scope: !602)
!611 = !DILocation(line: 168, column: 32, scope: !602)
!612 = !DILocation(line: 169, column: 5, scope: !602)
!613 = !{i64 2148175567}
!614 = !DILocation(line: 170, column: 12, scope: !602)
!615 = !DILocation(line: 170, column: 5, scope: !602)
!616 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !407, file: !407, line: 179, type: !408, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!617 = !DILocalVariable(name: "a", arg: 1, scope: !616, file: !407, line: 179, type: !410)
!618 = !DILocation(line: 179, column: 39, scope: !616)
!619 = !DILocation(line: 181, column: 5, scope: !616)
!620 = !{i64 2148175605}
!621 = !DILocalVariable(name: "tmp", scope: !616, file: !407, line: 182, type: !23)
!622 = !DILocation(line: 182, column: 15, scope: !616)
!623 = !DILocation(line: 182, column: 49, scope: !616)
!624 = !DILocation(line: 182, column: 52, scope: !616)
!625 = !DILocation(line: 182, column: 32, scope: !616)
!626 = !DILocation(line: 183, column: 5, scope: !616)
!627 = !{i64 2148175645}
!628 = !DILocation(line: 184, column: 12, scope: !616)
!629 = !DILocation(line: 184, column: 5, scope: !616)
!630 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !407, file: !407, line: 1099, type: !631, scopeLine: 1100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!631 = !DISubroutineType(types: !632)
!632 = !{!23, !400, !23, !23}
!633 = !DILocalVariable(name: "a", arg: 1, scope: !630, file: !407, line: 1099, type: !400)
!634 = !DILocation(line: 1099, column: 36, scope: !630)
!635 = !DILocalVariable(name: "e", arg: 2, scope: !630, file: !407, line: 1099, type: !23)
!636 = !DILocation(line: 1099, column: 49, scope: !630)
!637 = !DILocalVariable(name: "v", arg: 3, scope: !630, file: !407, line: 1099, type: !23)
!638 = !DILocation(line: 1099, column: 62, scope: !630)
!639 = !DILocalVariable(name: "exp", scope: !630, file: !407, line: 1101, type: !23)
!640 = !DILocation(line: 1101, column: 15, scope: !630)
!641 = !DILocation(line: 1101, column: 32, scope: !630)
!642 = !DILocation(line: 1102, column: 5, scope: !630)
!643 = !{i64 2148180539}
!644 = !DILocation(line: 1103, column: 34, scope: !630)
!645 = !DILocation(line: 1103, column: 37, scope: !630)
!646 = !DILocation(line: 1103, column: 58, scope: !630)
!647 = !DILocation(line: 1103, column: 5, scope: !630)
!648 = !DILocation(line: 1105, column: 5, scope: !630)
!649 = !{i64 2148180581}
!650 = !DILocation(line: 1106, column: 12, scope: !630)
!651 = !DILocation(line: 1106, column: 5, scope: !630)
!652 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !397, file: !397, line: 4390, type: !653, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!653 = !DISubroutineType(types: !654)
!654 = !{!23, !410, !23}
!655 = !DILocalVariable(name: "a", arg: 1, scope: !652, file: !397, line: 4390, type: !410)
!656 = !DILocation(line: 4390, column: 43, scope: !652)
!657 = !DILocalVariable(name: "c", arg: 2, scope: !652, file: !397, line: 4390, type: !23)
!658 = !DILocation(line: 4390, column: 56, scope: !652)
!659 = !DILocalVariable(name: "ret", scope: !652, file: !397, line: 4392, type: !23)
!660 = !DILocation(line: 4392, column: 15, scope: !652)
!661 = !DILocation(line: 4392, column: 21, scope: !652)
!662 = !DILocalVariable(name: "o", scope: !652, file: !397, line: 4393, type: !23)
!663 = !DILocation(line: 4393, column: 15, scope: !652)
!664 = !DILocalVariable(name: "tmp", scope: !665, file: !397, line: 4394, type: !139)
!665 = distinct !DILexicalBlock(scope: !652, file: !397, line: 4394, column: 5)
!666 = !DILocation(line: 4394, column: 5, scope: !665)
!667 = !DILocation(line: 4394, column: 5, scope: !668)
!668 = distinct !DILexicalBlock(scope: !665, file: !397, line: 4394, column: 5)
!669 = !DILocation(line: 4395, column: 9, scope: !670)
!670 = distinct !DILexicalBlock(scope: !668, file: !397, line: 4394, column: 52)
!671 = !DILocation(line: 4395, column: 9, scope: !672)
!672 = distinct !DILexicalBlock(scope: !670, file: !397, line: 4395, column: 9)
!673 = !DILocation(line: 4396, column: 15, scope: !670)
!674 = !DILocation(line: 4396, column: 13, scope: !670)
!675 = distinct !{!675, !666, !676, !194}
!676 = !DILocation(line: 4397, column: 5, scope: !665)
!677 = !DILocation(line: 4398, column: 12, scope: !652)
!678 = !DILocation(line: 4398, column: 5, scope: !652)
!679 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !407, file: !407, line: 428, type: !680, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!680 = !DISubroutineType(types: !681)
!681 = !{null, !400, !23}
!682 = !DILocalVariable(name: "a", arg: 1, scope: !679, file: !407, line: 428, type: !400)
!683 = !DILocation(line: 428, column: 34, scope: !679)
!684 = !DILocalVariable(name: "v", arg: 2, scope: !679, file: !407, line: 428, type: !23)
!685 = !DILocation(line: 428, column: 47, scope: !679)
!686 = !DILocation(line: 430, column: 5, scope: !679)
!687 = !{i64 2148177009}
!688 = !DILocation(line: 431, column: 23, scope: !679)
!689 = !DILocation(line: 431, column: 26, scope: !679)
!690 = !DILocation(line: 431, column: 30, scope: !679)
!691 = !DILocation(line: 431, column: 5, scope: !679)
!692 = !DILocation(line: 432, column: 5, scope: !679)
!693 = !{i64 2148177049}
!694 = !DILocation(line: 433, column: 1, scope: !679)
!695 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !397, file: !397, line: 4407, type: !653, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!696 = !DILocalVariable(name: "a", arg: 1, scope: !695, file: !397, line: 4407, type: !410)
!697 = !DILocation(line: 4407, column: 43, scope: !695)
!698 = !DILocalVariable(name: "c", arg: 2, scope: !695, file: !397, line: 4407, type: !23)
!699 = !DILocation(line: 4407, column: 56, scope: !695)
!700 = !DILocalVariable(name: "ret", scope: !695, file: !397, line: 4409, type: !23)
!701 = !DILocation(line: 4409, column: 15, scope: !695)
!702 = !DILocation(line: 4409, column: 21, scope: !695)
!703 = !DILocalVariable(name: "o", scope: !695, file: !397, line: 4410, type: !23)
!704 = !DILocation(line: 4410, column: 15, scope: !695)
!705 = !DILocalVariable(name: "tmp", scope: !706, file: !397, line: 4411, type: !139)
!706 = distinct !DILexicalBlock(scope: !695, file: !397, line: 4411, column: 5)
!707 = !DILocation(line: 4411, column: 5, scope: !706)
!708 = !DILocation(line: 4411, column: 5, scope: !709)
!709 = distinct !DILexicalBlock(scope: !706, file: !397, line: 4411, column: 5)
!710 = !DILocation(line: 4412, column: 9, scope: !711)
!711 = distinct !DILexicalBlock(scope: !709, file: !397, line: 4411, column: 52)
!712 = !DILocation(line: 4412, column: 9, scope: !713)
!713 = distinct !DILexicalBlock(scope: !711, file: !397, line: 4412, column: 9)
!714 = !DILocation(line: 4413, column: 15, scope: !711)
!715 = !DILocation(line: 4413, column: 13, scope: !711)
!716 = distinct !{!716, !707, !717, !194}
!717 = !DILocation(line: 4414, column: 5, scope: !706)
!718 = !DILocation(line: 4415, column: 12, scope: !695)
!719 = !DILocation(line: 4415, column: 5, scope: !695)
!720 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !407, file: !407, line: 2393, type: !721, scopeLine: 2394, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!721 = !DISubroutineType(types: !722)
!722 = !{!23, !400, !23}
!723 = !DILocalVariable(name: "a", arg: 1, scope: !720, file: !407, line: 2393, type: !400)
!724 = !DILocation(line: 2393, column: 36, scope: !720)
!725 = !DILocalVariable(name: "v", arg: 2, scope: !720, file: !407, line: 2393, type: !23)
!726 = !DILocation(line: 2393, column: 49, scope: !720)
!727 = !DILocation(line: 2395, column: 5, scope: !720)
!728 = !{i64 2148187197}
!729 = !DILocalVariable(name: "tmp", scope: !720, file: !407, line: 2396, type: !23)
!730 = !DILocation(line: 2396, column: 15, scope: !720)
!731 = !DILocation(line: 2396, column: 52, scope: !720)
!732 = !DILocation(line: 2396, column: 55, scope: !720)
!733 = !DILocation(line: 2396, column: 59, scope: !720)
!734 = !DILocation(line: 2396, column: 32, scope: !720)
!735 = !DILocation(line: 2397, column: 5, scope: !720)
!736 = !{i64 2148187237}
!737 = !DILocation(line: 2398, column: 12, scope: !720)
!738 = !DILocation(line: 2398, column: 5, scope: !720)
!739 = distinct !DISubprogram(name: "vatomic32_init", scope: !397, file: !397, line: 4190, type: !680, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!740 = !DILocalVariable(name: "a", arg: 1, scope: !739, file: !397, line: 4190, type: !400)
!741 = !DILocation(line: 4190, column: 29, scope: !739)
!742 = !DILocalVariable(name: "v", arg: 2, scope: !739, file: !397, line: 4190, type: !23)
!743 = !DILocation(line: 4190, column: 42, scope: !739)
!744 = !DILocation(line: 4192, column: 21, scope: !739)
!745 = !DILocation(line: 4192, column: 24, scope: !739)
!746 = !DILocation(line: 4192, column: 5, scope: !739)
!747 = !DILocation(line: 4193, column: 1, scope: !739)
!748 = distinct !DISubprogram(name: "vatomic32_write", scope: !407, file: !407, line: 415, type: !680, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!749 = !DILocalVariable(name: "a", arg: 1, scope: !748, file: !407, line: 415, type: !400)
!750 = !DILocation(line: 415, column: 30, scope: !748)
!751 = !DILocalVariable(name: "v", arg: 2, scope: !748, file: !407, line: 415, type: !23)
!752 = !DILocation(line: 415, column: 43, scope: !748)
!753 = !DILocation(line: 417, column: 5, scope: !748)
!754 = !{i64 2148176931}
!755 = !DILocation(line: 418, column: 23, scope: !748)
!756 = !DILocation(line: 418, column: 26, scope: !748)
!757 = !DILocation(line: 418, column: 30, scope: !748)
!758 = !DILocation(line: 418, column: 5, scope: !748)
!759 = !DILocation(line: 419, column: 5, scope: !748)
!760 = !{i64 2148176971}
!761 = !DILocation(line: 420, column: 1, scope: !748)
