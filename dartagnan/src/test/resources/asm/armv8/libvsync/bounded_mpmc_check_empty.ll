; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_empty.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }

@g_val = dso_local global [40 x i64] zeroinitializer, align 8, !dbg !0
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 8, !dbg !71
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !97
@.str = private unnamed_addr constant [15 x i8] c"idx < (20 * 2)\00", align 1, !dbg !25
@.str.1 = private unnamed_addr constant [52 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_empty.c\00", align 1, !dbg !32
@__PRETTY_FUNCTION__.reader = private unnamed_addr constant [21 x i8] c"void *reader(void *)\00", align 1, !dbg !37
@g_ret = dso_local global [40 x i64] zeroinitializer, align 8, !dbg !94
@.str.2 = private unnamed_addr constant [16 x i8] c"g_ret[idx] != 0\00", align 1, !dbg !43
@g_buf = dso_local global [40 x ptr] zeroinitializer, align 8, !dbg !66
@.str.3 = private unnamed_addr constant [18 x i8] c"found == (20 * 2)\00", align 1, !dbg !48
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !53
@.str.4 = private unnamed_addr constant [14 x i8] c"x == (20 * 2)\00", align 1, !dbg !56
@.str.5 = private unnamed_addr constant [27 x i8] c"ret == QUEUE_BOUNDED_EMPTY\00", align 1, !dbg !61
@.str.6 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !99
@.str.7 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !101
@.str.8 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1, !dbg !106
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1, !dbg !111
@.str.9 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !116
@.str.10 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !121

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @writer(ptr noundef %0) #0 !dbg !134 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !138, !DIExpression(), !139)
    #dbg_declare(ptr %3, !140, !DIExpression(), !141)
  %7 = load ptr, ptr %2, align 8, !dbg !142
  %8 = ptrtoint ptr %7 to i64, !dbg !143
  store i64 %8, ptr %3, align 8, !dbg !141
    #dbg_declare(ptr %4, !144, !DIExpression(), !153)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !154
    #dbg_declare(ptr %5, !155, !DIExpression(), !157)
  store i64 0, ptr %5, align 8, !dbg !157
  br label %9, !dbg !158

9:                                                ; preds = %31, %1
  %10 = load i64, ptr %5, align 8, !dbg !159
  %11 = icmp ult i64 %10, 20, !dbg !161
  br i1 %11, label %12, label %34, !dbg !162

12:                                               ; preds = %9
    #dbg_declare(ptr %6, !163, !DIExpression(), !165)
  %13 = load i64, ptr %3, align 8, !dbg !166
  %14 = mul i64 %13, 20, !dbg !167
  %15 = load i64, ptr %5, align 8, !dbg !168
  %16 = add i64 %14, %15, !dbg !169
  store i64 %16, ptr %6, align 8, !dbg !165
  %17 = load i64, ptr %3, align 8, !dbg !170
  %18 = mul i64 %17, 10, !dbg !171
  %19 = load i64, ptr %5, align 8, !dbg !172
  %20 = add i64 %18, %19, !dbg !173
  %21 = add i64 %20, 1, !dbg !174
  %22 = load i64, ptr %6, align 8, !dbg !175
  %23 = getelementptr inbounds [40 x i64], ptr @g_val, i64 0, i64 %22, !dbg !176
  store i64 %21, ptr %23, align 8, !dbg !177
  br label %24, !dbg !178

24:                                               ; preds = %29, %12
  %25 = load i64, ptr %6, align 8, !dbg !179
  %26 = getelementptr inbounds [40 x i64], ptr @g_val, i64 0, i64 %25, !dbg !180
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !181
  %28 = icmp ne i32 %27, 0, !dbg !182
  br i1 %28, label %29, label %30, !dbg !178

29:                                               ; preds = %24
  call void @verification_ignore(), !dbg !183
  br label %24, !dbg !178, !llvm.loop !185

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4), !dbg !188
  br label %31, !dbg !189

31:                                               ; preds = %30
  %32 = load i64, ptr %5, align 8, !dbg !190
  %33 = add i64 %32, 1, !dbg !190
  store i64 %33, ptr %5, align 8, !dbg !190
  br label %9, !dbg !191, !llvm.loop !192

34:                                               ; preds = %9
  ret ptr null, !dbg !194
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 !dbg !195 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !199, !DIExpression(), !200)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !201, !DIExpression(), !202)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !203, !DIExpression(), !204)
  store i32 %3, ptr %8, align 4
    #dbg_declare(ptr %8, !205, !DIExpression(), !206)
  %9 = load i32, ptr %6, align 4, !dbg !207
  %10 = load ptr, ptr %5, align 8, !dbg !208
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 3, !dbg !209
  store i32 %9, ptr %11, align 4, !dbg !210
  %12 = load ptr, ptr %5, align 8, !dbg !211
  %13 = getelementptr inbounds %struct.xbo_s, ptr %12, i32 0, i32 0, !dbg !212
  store i32 %9, ptr %13, align 4, !dbg !213
  %14 = load i32, ptr %7, align 4, !dbg !214
  %15 = load ptr, ptr %5, align 8, !dbg !215
  %16 = getelementptr inbounds %struct.xbo_s, ptr %15, i32 0, i32 1, !dbg !216
  store i32 %14, ptr %16, align 4, !dbg !217
  %17 = load i32, ptr %8, align 4, !dbg !218
  %18 = load ptr, ptr %5, align 8, !dbg !219
  %19 = getelementptr inbounds %struct.xbo_s, ptr %18, i32 0, i32 2, !dbg !220
  store i32 %17, ptr %19, align 4, !dbg !221
  ret void, !dbg !222
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !223 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !228, !DIExpression(), !229)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !230, !DIExpression(), !231)
    #dbg_declare(ptr %6, !232, !DIExpression(), !233)
    #dbg_declare(ptr %7, !234, !DIExpression(), !235)
  %8 = load ptr, ptr %4, align 8, !dbg !236
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0, !dbg !237
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !238
  store i32 %10, ptr %6, align 4, !dbg !239
  %11 = load i32, ptr %6, align 4, !dbg !240
  %12 = load ptr, ptr %4, align 8, !dbg !242
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3, !dbg !243
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13), !dbg !244
  %15 = sub i32 %11, %14, !dbg !245
  %16 = load ptr, ptr %4, align 8, !dbg !246
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5, !dbg !247
  %18 = load i32, ptr %17, align 8, !dbg !247
  %19 = icmp eq i32 %15, %18, !dbg !248
  br i1 %19, label %20, label %21, !dbg !249

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4, !dbg !250
  br label %51, !dbg !250

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4, !dbg !252
  %23 = add i32 %22, 1, !dbg !253
  store i32 %23, ptr %7, align 4, !dbg !254
  %24 = load ptr, ptr %4, align 8, !dbg !255
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0, !dbg !257
  %26 = load i32, ptr %6, align 4, !dbg !258
  %27 = load i32, ptr %7, align 4, !dbg !259
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27), !dbg !260
  %29 = load i32, ptr %6, align 4, !dbg !261
  %30 = icmp ne i32 %28, %29, !dbg !262
  br i1 %30, label %31, label %32, !dbg !263

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4, !dbg !264
  br label %51, !dbg !264

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 8, !dbg !266
  %34 = load ptr, ptr %4, align 8, !dbg !267
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4, !dbg !268
  %36 = load ptr, ptr %35, align 8, !dbg !268
  %37 = load i32, ptr %6, align 4, !dbg !269
  %38 = load ptr, ptr %4, align 8, !dbg !270
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5, !dbg !271
  %40 = load i32, ptr %39, align 8, !dbg !271
  %41 = urem i32 %37, %40, !dbg !272
  %42 = zext i32 %41 to i64, !dbg !267
  %43 = getelementptr inbounds ptr, ptr %36, i64 %42, !dbg !267
  store ptr %33, ptr %43, align 8, !dbg !273
  %44 = load ptr, ptr %4, align 8, !dbg !274
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 1, !dbg !275
  %46 = load i32, ptr %6, align 4, !dbg !276
  %47 = call i32 @vatomic32_await_eq_acq(ptr noundef %45, i32 noundef %46), !dbg !277
  %48 = load ptr, ptr %4, align 8, !dbg !278
  %49 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %48, i32 0, i32 1, !dbg !279
  %50 = load i32, ptr %7, align 4, !dbg !280
  call void @vatomic32_write_rel(ptr noundef %49, i32 noundef %50), !dbg !281
  store i32 0, ptr %3, align 4, !dbg !282
  br label %51, !dbg !282

51:                                               ; preds = %32, %31, %20
  %52 = load i32, ptr %3, align 4, !dbg !283
  ret i32 %52, !dbg !283
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_ignore() #0 !dbg !284 {
  ret void, !dbg !288
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @xbo_reset(ptr noundef %0) #0 !dbg !289 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !292, !DIExpression(), !293)
  %3 = load ptr, ptr %2, align 8, !dbg !294
  %4 = getelementptr inbounds %struct.xbo_s, ptr %3, i32 0, i32 0, !dbg !295
  %5 = load i32, ptr %4, align 4, !dbg !295
  %6 = load ptr, ptr %2, align 8, !dbg !296
  %7 = getelementptr inbounds %struct.xbo_s, ptr %6, i32 0, i32 3, !dbg !297
  store i32 %5, ptr %7, align 4, !dbg !298
  ret void, !dbg !299
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @reader(ptr noundef %0) #0 !dbg !300 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !301, !DIExpression(), !302)
    #dbg_declare(ptr %3, !303, !DIExpression(), !304)
  %7 = load ptr, ptr %2, align 8, !dbg !305
  %8 = ptrtoint ptr %7 to i64, !dbg !306
  store i64 %8, ptr %3, align 8, !dbg !304
  br label %9, !dbg !307

9:                                                ; preds = %1
  br label %10, !dbg !308

10:                                               ; preds = %9
  %11 = load i64, ptr %3, align 8, !dbg !310
  br label %12, !dbg !310

12:                                               ; preds = %10
  br label %13, !dbg !312

13:                                               ; preds = %12
  br label %14, !dbg !310

14:                                               ; preds = %13
  br label %15, !dbg !308

15:                                               ; preds = %14
    #dbg_declare(ptr %4, !314, !DIExpression(), !315)
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2), !dbg !316
  br label %16, !dbg !317

16:                                               ; preds = %41, %15
    #dbg_declare(ptr %5, !318, !DIExpression(), !320)
  store ptr null, ptr %5, align 8, !dbg !320
  %17 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %5), !dbg !321
  %18 = icmp eq i32 %17, 0, !dbg !323
  br i1 %18, label %19, label %39, !dbg !324

19:                                               ; preds = %16
    #dbg_declare(ptr %6, !325, !DIExpression(), !327)
  %20 = call i32 @vatomic32_get_inc_rlx(ptr noundef @g_cs_x), !dbg !328
  store i32 %20, ptr %6, align 4, !dbg !327
  %21 = load i32, ptr %6, align 4, !dbg !329
  %22 = icmp ult i32 %21, 40, !dbg !329
  br i1 %22, label %23, label %24, !dbg !332

23:                                               ; preds = %19
  br label %25, !dbg !332

24:                                               ; preds = %19
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 86, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !329
  unreachable, !dbg !329

25:                                               ; preds = %23
  %26 = load ptr, ptr %5, align 8, !dbg !333
  %27 = load i64, ptr %26, align 8, !dbg !334
  %28 = load i32, ptr %6, align 4, !dbg !335
  %29 = zext i32 %28 to i64, !dbg !336
  %30 = getelementptr inbounds [40 x i64], ptr @g_ret, i64 0, i64 %29, !dbg !336
  store i64 %27, ptr %30, align 8, !dbg !337
  %31 = load i32, ptr %6, align 4, !dbg !338
  %32 = zext i32 %31 to i64, !dbg !338
  %33 = getelementptr inbounds [40 x i64], ptr @g_ret, i64 0, i64 %32, !dbg !338
  %34 = load i64, ptr %33, align 8, !dbg !338
  %35 = icmp ne i64 %34, 0, !dbg !338
  br i1 %35, label %36, label %37, !dbg !341

36:                                               ; preds = %25
  br label %38, !dbg !341

37:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.reader) #4, !dbg !338
  unreachable, !dbg !338

38:                                               ; preds = %36
  br label %40, !dbg !342

39:                                               ; preds = %16
  call void @verification_ignore(), !dbg !343
  br label %40

40:                                               ; preds = %39, %38
  call void @xbo_reset(ptr noundef %4), !dbg !345
  br label %41, !dbg !346

41:                                               ; preds = %40
  %42 = call i32 @vatomic32_read_rlx(ptr noundef @g_cs_x), !dbg !347
  %43 = icmp ne i32 %42, 40, !dbg !348
  br i1 %43, label %16, label %44, !dbg !346, !llvm.loop !349

44:                                               ; preds = %41
  ret ptr null, !dbg !351
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !352 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !355, !DIExpression(), !356)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !357, !DIExpression(), !358)
    #dbg_declare(ptr %6, !359, !DIExpression(), !360)
    #dbg_declare(ptr %7, !361, !DIExpression(), !362)
  %8 = load ptr, ptr %4, align 8, !dbg !363
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2, !dbg !364
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !365
  store i32 %10, ptr %6, align 4, !dbg !366
  %11 = load i32, ptr %6, align 4, !dbg !367
  %12 = add i32 %11, 1, !dbg !368
  store i32 %12, ptr %7, align 4, !dbg !369
  %13 = load i32, ptr %6, align 4, !dbg !370
  %14 = load ptr, ptr %4, align 8, !dbg !372
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1, !dbg !373
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15), !dbg !374
  %17 = icmp eq i32 %13, %16, !dbg !375
  br i1 %17, label %18, label %19, !dbg !376

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4, !dbg !377
  br label %48, !dbg !377

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 8, !dbg !379
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2, !dbg !381
  %22 = load i32, ptr %6, align 4, !dbg !382
  %23 = load i32, ptr %7, align 4, !dbg !383
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23), !dbg !384
  %25 = load i32, ptr %6, align 4, !dbg !385
  %26 = icmp ne i32 %24, %25, !dbg !386
  br i1 %26, label %27, label %28, !dbg !387

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4, !dbg !388
  br label %48, !dbg !388

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 8, !dbg !390
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4, !dbg !391
  %31 = load ptr, ptr %30, align 8, !dbg !391
  %32 = load i32, ptr %6, align 4, !dbg !392
  %33 = load ptr, ptr %4, align 8, !dbg !393
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5, !dbg !394
  %35 = load i32, ptr %34, align 8, !dbg !394
  %36 = urem i32 %32, %35, !dbg !395
  %37 = zext i32 %36 to i64, !dbg !390
  %38 = getelementptr inbounds ptr, ptr %31, i64 %37, !dbg !390
  %39 = load ptr, ptr %38, align 8, !dbg !390
  %40 = load ptr, ptr %5, align 8, !dbg !396
  store ptr %39, ptr %40, align 8, !dbg !397
  %41 = load ptr, ptr %4, align 8, !dbg !398
  %42 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %41, i32 0, i32 3, !dbg !399
  %43 = load i32, ptr %6, align 4, !dbg !400
  %44 = call i32 @vatomic32_await_eq_rlx(ptr noundef %42, i32 noundef %43), !dbg !401
  %45 = load ptr, ptr %4, align 8, !dbg !402
  %46 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %45, i32 0, i32 3, !dbg !403
  %47 = load i32, ptr %7, align 4, !dbg !404
  call void @vatomic32_write_rel(ptr noundef %46, i32 noundef %47), !dbg !405
  store i32 0, ptr %3, align 4, !dbg !406
  br label %48, !dbg !406

48:                                               ; preds = %28, %27, %18
  %49 = load i32, ptr %3, align 4, !dbg !407
  ret i32 %49, !dbg !407
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !408 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !413, !DIExpression(), !414)
  %3 = load ptr, ptr %2, align 8, !dbg !415
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !416
  ret i32 %4, !dbg !417
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !418 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !424, !DIExpression(), !425)
    #dbg_declare(ptr %3, !426, !DIExpression(), !427)
  %4 = load ptr, ptr %2, align 8, !dbg !428
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !429
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !430, !srcloc !431
  store i32 %6, ptr %3, align 4, !dbg !430
  %7 = load i32, ptr %3, align 4, !dbg !432
  ret i32 %7, !dbg !433
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !434 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 40), !dbg !438
    #dbg_declare(ptr %2, !439, !DIExpression(), !445)
    #dbg_declare(ptr %3, !446, !DIExpression(), !448)
  store i64 0, ptr %3, align 8, !dbg !448
  br label %12, !dbg !449

12:                                               ; preds = %21, %0
  %13 = load i64, ptr %3, align 8, !dbg !450
  %14 = icmp ult i64 %13, 2, !dbg !452
  br i1 %14, label %15, label %24, !dbg !453

15:                                               ; preds = %12
  %16 = load i64, ptr %3, align 8, !dbg !454
  %17 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %16, !dbg !456
  %18 = load i64, ptr %3, align 8, !dbg !457
  %19 = inttoptr i64 %18 to ptr, !dbg !458
  %20 = call i32 @pthread_create(ptr noundef %17, ptr noundef null, ptr noundef @writer, ptr noundef %19) #5, !dbg !459
  br label %21, !dbg !460

21:                                               ; preds = %15
  %22 = load i64, ptr %3, align 8, !dbg !461
  %23 = add i64 %22, 1, !dbg !461
  store i64 %23, ptr %3, align 8, !dbg !461
  br label %12, !dbg !462, !llvm.loop !463

24:                                               ; preds = %12
    #dbg_declare(ptr %4, !465, !DIExpression(), !467)
  store i64 0, ptr %4, align 8, !dbg !467
  br label %25, !dbg !468

25:                                               ; preds = %35, %24
  %26 = load i64, ptr %4, align 8, !dbg !469
  %27 = icmp ult i64 %26, 2, !dbg !471
  br i1 %27, label %28, label %38, !dbg !472

28:                                               ; preds = %25
  %29 = load i64, ptr %4, align 8, !dbg !473
  %30 = add i64 2, %29, !dbg !475
  %31 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %30, !dbg !476
  %32 = load i64, ptr %4, align 8, !dbg !477
  %33 = inttoptr i64 %32 to ptr, !dbg !478
  %34 = call i32 @pthread_create(ptr noundef %31, ptr noundef null, ptr noundef @reader, ptr noundef %33) #5, !dbg !479
  br label %35, !dbg !480

35:                                               ; preds = %28
  %36 = load i64, ptr %4, align 8, !dbg !481
  %37 = add i64 %36, 1, !dbg !481
  store i64 %37, ptr %4, align 8, !dbg !481
  br label %25, !dbg !482, !llvm.loop !483

38:                                               ; preds = %25
    #dbg_declare(ptr %5, !485, !DIExpression(), !487)
  store i64 0, ptr %5, align 8, !dbg !487
  br label %39, !dbg !488

39:                                               ; preds = %47, %38
  %40 = load i64, ptr %5, align 8, !dbg !489
  %41 = icmp ult i64 %40, 4, !dbg !491
  br i1 %41, label %42, label %50, !dbg !492

42:                                               ; preds = %39
  %43 = load i64, ptr %5, align 8, !dbg !493
  %44 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %43, !dbg !495
  %45 = load i64, ptr %44, align 8, !dbg !495
  %46 = call i32 @pthread_join(i64 noundef %45, ptr noundef null), !dbg !496
  br label %47, !dbg !497

47:                                               ; preds = %42
  %48 = load i64, ptr %5, align 8, !dbg !498
  %49 = add i64 %48, 1, !dbg !498
  store i64 %49, ptr %5, align 8, !dbg !498
  br label %39, !dbg !499, !llvm.loop !500

50:                                               ; preds = %39
    #dbg_declare(ptr %6, !502, !DIExpression(), !503)
  store i32 0, ptr %6, align 4, !dbg !503
    #dbg_declare(ptr %7, !504, !DIExpression(), !506)
  store i32 0, ptr %7, align 4, !dbg !506
  br label %51, !dbg !507

51:                                               ; preds = %79, %50
  %52 = load i32, ptr %7, align 4, !dbg !508
  %53 = icmp slt i32 %52, 40, !dbg !510
  br i1 %53, label %54, label %82, !dbg !511

54:                                               ; preds = %51
    #dbg_declare(ptr %8, !512, !DIExpression(), !515)
  store i32 0, ptr %8, align 4, !dbg !515
  br label %55, !dbg !516

55:                                               ; preds = %75, %54
  %56 = load i32, ptr %8, align 4, !dbg !517
  %57 = icmp slt i32 %56, 40, !dbg !519
  br i1 %57, label %58, label %78, !dbg !520

58:                                               ; preds = %55
  %59 = load i32, ptr %7, align 4, !dbg !521
  %60 = sext i32 %59 to i64, !dbg !524
  %61 = getelementptr inbounds [40 x i64], ptr @g_val, i64 0, i64 %60, !dbg !524
  %62 = load i64, ptr %61, align 8, !dbg !524
  %63 = load i32, ptr %8, align 4, !dbg !525
  %64 = sext i32 %63 to i64, !dbg !526
  %65 = getelementptr inbounds [40 x i64], ptr @g_ret, i64 0, i64 %64, !dbg !526
  %66 = load i64, ptr %65, align 8, !dbg !526
  %67 = icmp eq i64 %62, %66, !dbg !527
  br i1 %67, label %68, label %74, !dbg !528

68:                                               ; preds = %58
  %69 = load i32, ptr %7, align 4, !dbg !529
  %70 = sext i32 %69 to i64, !dbg !531
  %71 = getelementptr inbounds [40 x i64], ptr @g_val, i64 0, i64 %70, !dbg !531
  store i64 16777215, ptr %71, align 8, !dbg !532
  %72 = load i32, ptr %6, align 4, !dbg !533
  %73 = add nsw i32 %72, 1, !dbg !533
  store i32 %73, ptr %6, align 4, !dbg !533
  br label %78, !dbg !534

74:                                               ; preds = %58
  br label %75, !dbg !535

75:                                               ; preds = %74
  %76 = load i32, ptr %8, align 4, !dbg !536
  %77 = add nsw i32 %76, 1, !dbg !536
  store i32 %77, ptr %8, align 4, !dbg !536
  br label %55, !dbg !537, !llvm.loop !538

78:                                               ; preds = %68, %55
  br label %79, !dbg !540

79:                                               ; preds = %78
  %80 = load i32, ptr %7, align 4, !dbg !541
  %81 = add nsw i32 %80, 1, !dbg !541
  store i32 %81, ptr %7, align 4, !dbg !541
  br label %51, !dbg !542, !llvm.loop !543

82:                                               ; preds = %51
  %83 = load i32, ptr %6, align 4, !dbg !545
  %84 = icmp eq i32 %83, 40, !dbg !545
  br i1 %84, label %85, label %86, !dbg !548

85:                                               ; preds = %82
  br label %87, !dbg !548

86:                                               ; preds = %82
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !545
  unreachable, !dbg !545

87:                                               ; preds = %85
    #dbg_declare(ptr %9, !549, !DIExpression(), !550)
  %88 = call i32 @vatomic32_read(ptr noundef @g_cs_x), !dbg !551
  store i32 %88, ptr %9, align 4, !dbg !550
  %89 = load i32, ptr %9, align 4, !dbg !552
  %90 = icmp eq i32 %89, 40, !dbg !552
  br i1 %90, label %91, label %92, !dbg !555

91:                                               ; preds = %87
  br label %93, !dbg !555

92:                                               ; preds = %87
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !552
  unreachable, !dbg !552

93:                                               ; preds = %91
    #dbg_declare(ptr %10, !556, !DIExpression(), !557)
  store ptr null, ptr %10, align 8, !dbg !557
    #dbg_declare(ptr %11, !558, !DIExpression(), !559)
  %94 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %10), !dbg !560
  store i32 %94, ptr %11, align 4, !dbg !559
  %95 = load i32, ptr %11, align 4, !dbg !561
  %96 = icmp eq i32 %95, 2, !dbg !561
  br i1 %96, label %97, label %98, !dbg !564

97:                                               ; preds = %93
  br label %99, !dbg !564

98:                                               ; preds = %93
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 134, ptr noundef @__PRETTY_FUNCTION__.main) #4, !dbg !561
  unreachable, !dbg !561

99:                                               ; preds = %97
  br label %100, !dbg !565

100:                                              ; preds = %99
  br label %101, !dbg !566

101:                                              ; preds = %100
  %102 = load ptr, ptr %10, align 8, !dbg !568
  br label %103, !dbg !568

103:                                              ; preds = %101
  %104 = load i32, ptr %11, align 4, !dbg !570
  br label %105, !dbg !570

105:                                              ; preds = %103
  %106 = load i32, ptr %9, align 4, !dbg !572
  br label %107, !dbg !572

107:                                              ; preds = %105
  br label %108, !dbg !574

108:                                              ; preds = %107
  br label %109, !dbg !572

109:                                              ; preds = %108
  br label %110, !dbg !570

110:                                              ; preds = %109
  br label %111, !dbg !568

111:                                              ; preds = %110
  br label %112, !dbg !566

112:                                              ; preds = %111
  ret i32 0, !dbg !576
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !577 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !580, !DIExpression(), !581)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !582, !DIExpression(), !583)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !584, !DIExpression(), !585)
  %7 = load ptr, ptr %5, align 8, !dbg !586
  %8 = icmp ne ptr %7, null, !dbg !586
  br i1 %8, label %9, label %11, !dbg !586

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !589

10:                                               ; preds = %9
  br label %12, !dbg !589

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !586
  unreachable, !dbg !586

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !590
  %14 = icmp ne i32 %13, 0, !dbg !590
  br i1 %14, label %15, label %17, !dbg !590

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !593

16:                                               ; preds = %15
  br label %18, !dbg !593

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.8, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4, !dbg !590
  unreachable, !dbg !590

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 8, !dbg !594
  %20 = load ptr, ptr %4, align 8, !dbg !595
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4, !dbg !596
  store ptr %19, ptr %21, align 8, !dbg !597
  %22 = load i32, ptr %6, align 4, !dbg !598
  %23 = load ptr, ptr %4, align 8, !dbg !599
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5, !dbg !600
  store i32 %22, ptr %24, align 8, !dbg !601
  %25 = load ptr, ptr %4, align 8, !dbg !602
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2, !dbg !603
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !604
  %27 = load ptr, ptr %4, align 8, !dbg !605
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3, !dbg !606
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !607
  %29 = load ptr, ptr %4, align 8, !dbg !608
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0, !dbg !609
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0), !dbg !610
  %31 = load ptr, ptr %4, align 8, !dbg !611
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1, !dbg !612
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0), !dbg !613
  ret void, !dbg !614
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !615 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !616, !DIExpression(), !617)
    #dbg_declare(ptr %3, !618, !DIExpression(), !619)
  %4 = load ptr, ptr %2, align 8, !dbg !620
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !621
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !622, !srcloc !623
  store i32 %6, ptr %3, align 4, !dbg !622
  %7 = load i32, ptr %3, align 4, !dbg !624
  ret i32 %7, !dbg !625
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !626 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !627, !DIExpression(), !628)
    #dbg_declare(ptr %3, !629, !DIExpression(), !630)
  %4 = load ptr, ptr %2, align 8, !dbg !631
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !632
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !633, !srcloc !634
  store i32 %6, ptr %3, align 4, !dbg !633
  %7 = load i32, ptr %3, align 4, !dbg !635
  ret i32 %7, !dbg !636
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !637 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !641, !DIExpression(), !642)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !643, !DIExpression(), !644)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !645, !DIExpression(), !646)
    #dbg_declare(ptr %7, !647, !DIExpression(), !648)
    #dbg_declare(ptr %8, !649, !DIExpression(), !650)
  %9 = load i32, ptr %6, align 4, !dbg !651
  %10 = load i32, ptr %5, align 4, !dbg !652
  %11 = load ptr, ptr %4, align 8, !dbg !653
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !654
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astlxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !655, !srcloc !656
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !655
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !655
  store i32 %14, ptr %7, align 4, !dbg !655
  store i32 %15, ptr %8, align 4, !dbg !655
  %16 = load i32, ptr %7, align 4, !dbg !657
  ret i32 %16, !dbg !658
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !659 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !662, !DIExpression(), !663)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !664, !DIExpression(), !665)
    #dbg_declare(ptr %5, !666, !DIExpression(), !667)
  %6 = load i32, ptr %4, align 4, !dbg !668
  %7 = load ptr, ptr %3, align 8, !dbg !669
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !670
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !671, !srcloc !672
  store i32 %9, ptr %5, align 4, !dbg !671
  %10 = load i32, ptr %5, align 4, !dbg !673
  ret i32 %10, !dbg !674
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !675 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !678, !DIExpression(), !679)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !680, !DIExpression(), !681)
  %5 = load i32, ptr %4, align 4, !dbg !682
  %6 = load ptr, ptr %3, align 8, !dbg !683
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !684
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !685, !srcloc !686
  ret void, !dbg !687
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !688 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !689, !DIExpression(), !690)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !691, !DIExpression(), !692)
    #dbg_declare(ptr %5, !693, !DIExpression(), !694)
  %6 = load i32, ptr %4, align 4, !dbg !695
  %7 = load ptr, ptr %3, align 8, !dbg !696
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !697
  %9 = call i32 asm sideeffect "ldr ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !698, !srcloc !699
  store i32 %9, ptr %5, align 4, !dbg !698
  %10 = load i32, ptr %5, align 4, !dbg !700
  ret i32 %10, !dbg !701
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !702 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !705, !DIExpression(), !706)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !707, !DIExpression(), !708)
    #dbg_declare(ptr %5, !709, !DIExpression(), !710)
    #dbg_declare(ptr %6, !711, !DIExpression(), !712)
    #dbg_declare(ptr %7, !713, !DIExpression(), !714)
  %8 = load i32, ptr %4, align 4, !dbg !715
  %9 = load ptr, ptr %3, align 8, !dbg !716
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !717
  %11 = call { i32, i32, i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Aadd ${1:w}, ${0:w}, ${3:w}\0Astxr ${2:w}, ${1:w}, $4\0Acbnz ${2:w}, 1b\0A", "=&r,=&r,=&r,=&r,*Q,3,~{memory},~{cc}"(ptr elementtype(i32) %10, i32 %8) #5, !dbg !715, !srcloc !718
  %12 = extractvalue { i32, i32, i32, i32 } %11, 0, !dbg !715
  %13 = extractvalue { i32, i32, i32, i32 } %11, 1, !dbg !715
  %14 = extractvalue { i32, i32, i32, i32 } %11, 2, !dbg !715
  %15 = extractvalue { i32, i32, i32, i32 } %11, 3, !dbg !715
  store i32 %12, ptr %5, align 4, !dbg !715
  store i32 %13, ptr %7, align 4, !dbg !715
  store i32 %14, ptr %6, align 4, !dbg !715
  store i32 %15, ptr %4, align 4, !dbg !715
  %16 = load i32, ptr %5, align 4, !dbg !719
  ret i32 %16, !dbg !720
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !721 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !722, !DIExpression(), !723)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !724, !DIExpression(), !725)
  %5 = load ptr, ptr %3, align 8, !dbg !726
  %6 = load i32, ptr %4, align 4, !dbg !727
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !728
  ret void, !dbg !729
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !730 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !731, !DIExpression(), !732)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !733, !DIExpression(), !734)
  %5 = load i32, ptr %4, align 4, !dbg !735
  %6 = load ptr, ptr %3, align 8, !dbg !736
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !737
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !738, !srcloc !739
  ret void, !dbg !740
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!126, !127, !128, !129, !130, !131, !132}
!llvm.ident = !{!133}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_val", scope: !2, file: !27, line: 49, type: !96, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !24, splitDebugInlining: false, nameTableKind: None)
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
!13 = !{!14, !19, !20}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !17, line: 79, baseType: !18)
!17 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!18 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !22)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !23, line: 18, baseType: !18)
!23 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!24 = !{!25, !32, !37, !43, !48, !53, !56, !61, !66, !71, !0, !94, !97, !99, !101, !106, !111, !116, !121}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !27, line: 86, type: !28, isLocal: true, isDefinition: true)
!27 = !DIFile(filename: "libvsync/test/queue/bounded_mpmc_check_empty.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "43cfbe59d7427318501310d352f4747a")
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 120, elements: !30)
!29 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!30 = !{!31}
!31 = !DISubrange(count: 15)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !27, line: 86, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 416, elements: !35)
!35 = !{!36}
!36 = !DISubrange(count: 52)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(scope: null, file: !27, line: 86, type: !39, isLocal: true, isDefinition: true)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 168, elements: !41)
!40 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!41 = !{!42}
!42 = !DISubrange(count: 21)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !27, line: 88, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 16)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !27, line: 128, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 144, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 18)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !27, line: 128, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 120, elements: !30)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !27, line: 130, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 112, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 14)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !27, line: 134, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 216, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 27)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !27, line: 46, type: !68, isLocal: false, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 2560, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 40)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !27, line: 47, type: !73, isLocal: false, isDefinition: true)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_mpmc_t", file: !74, line: 40, baseType: !75)
!74 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_mpmc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0ec10f013cd01e09b89287774515690b")
!75 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "bounded_mpmc_s", file: !74, line: 31, size: 256, elements: !76)
!76 = !{!77, !88, !89, !90, !91, !93}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "phead", scope: !75, file: !74, line: 32, baseType: !78, size: 32, align: 32)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !79, line: 35, baseType: !80)
!79 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !79, line: 33, size: 32, align: 32, elements: !81)
!81 = !{!82}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !80, file: !79, line: 34, baseType: !83, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !84)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !85, line: 26, baseType: !86)
!85 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !87, line: 42, baseType: !7)
!87 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!88 = !DIDerivedType(tag: DW_TAG_member, name: "ptail", scope: !75, file: !74, line: 33, baseType: !78, size: 32, align: 32, offset: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "chead", scope: !75, file: !74, line: 35, baseType: !78, size: 32, align: 32, offset: 64)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "ctail", scope: !75, file: !74, line: 36, baseType: !78, size: 32, align: 32, offset: 96)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !75, file: !74, line: 38, baseType: !92, size: 64, offset: 128)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !75, file: !74, line: 39, baseType: !83, size: 32, offset: 192)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(name: "g_ret", scope: !2, file: !27, line: 50, type: !96, isLocal: false, isDefinition: true)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 2560, elements: !69)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !27, line: 51, type: !78, isLocal: false, isDefinition: true)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !74, line: 52, type: !28, isLocal: true, isDefinition: true)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !74, line: 52, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 176, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 22)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !74, line: 52, type: !108, isLocal: true, isDefinition: true)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 392, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 49)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !74, line: 52, type: !113, isLocal: true, isDefinition: true)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 488, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 61)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !74, line: 53, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 152, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 19)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !74, line: 53, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 248, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 31)
!126 = !{i32 7, !"Dwarf Version", i32 5}
!127 = !{i32 2, !"Debug Info Version", i32 3}
!128 = !{i32 1, !"wchar_size", i32 4}
!129 = !{i32 8, !"PIC Level", i32 2}
!130 = !{i32 7, !"PIE Level", i32 2}
!131 = !{i32 7, !"uwtable", i32 2}
!132 = !{i32 7, !"frame-pointer", i32 1}
!133 = !{!"Debian clang version 19.1.7 (3+b1)"}
!134 = distinct !DISubprogram(name: "writer", scope: !27, file: !27, line: 54, type: !135, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !137)
!135 = !DISubroutineType(types: !136)
!136 = !{!19, !19}
!137 = !{}
!138 = !DILocalVariable(name: "arg", arg: 1, scope: !134, file: !27, line: 54, type: !19)
!139 = !DILocation(line: 54, column: 14, scope: !134)
!140 = !DILocalVariable(name: "tid", scope: !134, file: !27, line: 56, type: !14)
!141 = !DILocation(line: 56, column: 16, scope: !134)
!142 = !DILocation(line: 56, column: 34, scope: !134)
!143 = !DILocation(line: 56, column: 22, scope: !134)
!144 = !DILocalVariable(name: "xbo", scope: !134, file: !27, line: 58, type: !145)
!145 = !DIDerivedType(tag: DW_TAG_typedef, name: "xbo_t", file: !146, line: 49, baseType: !147)
!146 = !DIFile(filename: "libvsync/include/vsync/utils/xbo.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "84aa17cfb54b01dfe80c8934c3eb1805")
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "xbo_s", file: !146, line: 45, size: 128, elements: !148)
!148 = !{!149, !150, !151, !152}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !147, file: !146, line: 46, baseType: !83, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !147, file: !146, line: 46, baseType: !83, size: 32, offset: 32)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "factor", scope: !147, file: !146, line: 47, baseType: !83, size: 32, offset: 64)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !147, file: !146, line: 48, baseType: !83, size: 32, offset: 96)
!153 = !DILocation(line: 58, column: 11, scope: !134)
!154 = !DILocation(line: 59, column: 5, scope: !134)
!155 = !DILocalVariable(name: "i", scope: !156, file: !27, line: 61, type: !21)
!156 = distinct !DILexicalBlock(scope: !134, file: !27, line: 61, column: 5)
!157 = !DILocation(line: 61, column: 18, scope: !156)
!158 = !DILocation(line: 61, column: 10, scope: !156)
!159 = !DILocation(line: 61, column: 25, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !27, line: 61, column: 5)
!161 = !DILocation(line: 61, column: 27, scope: !160)
!162 = !DILocation(line: 61, column: 5, scope: !156)
!163 = !DILocalVariable(name: "idx", scope: !164, file: !27, line: 62, type: !21)
!164 = distinct !DILexicalBlock(scope: !160, file: !27, line: 61, column: 42)
!165 = !DILocation(line: 62, column: 17, scope: !164)
!166 = !DILocation(line: 62, column: 23, scope: !164)
!167 = !DILocation(line: 62, column: 27, scope: !164)
!168 = !DILocation(line: 62, column: 38, scope: !164)
!169 = !DILocation(line: 62, column: 36, scope: !164)
!170 = !DILocation(line: 63, column: 23, scope: !164)
!171 = !DILocation(line: 63, column: 27, scope: !164)
!172 = !DILocation(line: 63, column: 42, scope: !164)
!173 = !DILocation(line: 63, column: 40, scope: !164)
!174 = !DILocation(line: 63, column: 44, scope: !164)
!175 = !DILocation(line: 63, column: 15, scope: !164)
!176 = !DILocation(line: 63, column: 9, scope: !164)
!177 = !DILocation(line: 63, column: 21, scope: !164)
!178 = !DILocation(line: 64, column: 9, scope: !164)
!179 = !DILocation(line: 64, column: 50, scope: !164)
!180 = !DILocation(line: 64, column: 44, scope: !164)
!181 = !DILocation(line: 64, column: 16, scope: !164)
!182 = !DILocation(line: 64, column: 56, scope: !164)
!183 = !DILocation(line: 66, column: 13, scope: !184)
!184 = distinct !DILexicalBlock(scope: !164, file: !27, line: 64, column: 77)
!185 = distinct !{!185, !178, !186, !187}
!186 = !DILocation(line: 67, column: 9, scope: !164)
!187 = !{!"llvm.loop.mustprogress"}
!188 = !DILocation(line: 68, column: 9, scope: !164)
!189 = !DILocation(line: 69, column: 5, scope: !164)
!190 = !DILocation(line: 61, column: 38, scope: !160)
!191 = !DILocation(line: 61, column: 5, scope: !160)
!192 = distinct !{!192, !162, !193, !187}
!193 = !DILocation(line: 69, column: 5, scope: !156)
!194 = !DILocation(line: 70, column: 5, scope: !134)
!195 = distinct !DISubprogram(name: "xbo_init", scope: !146, file: !146, line: 65, type: !196, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!196 = !DISubroutineType(types: !197)
!197 = !{null, !198, !83, !83, !83}
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!199 = !DILocalVariable(name: "xbo", arg: 1, scope: !195, file: !146, line: 65, type: !198)
!200 = !DILocation(line: 65, column: 17, scope: !195)
!201 = !DILocalVariable(name: "min", arg: 2, scope: !195, file: !146, line: 65, type: !83)
!202 = !DILocation(line: 65, column: 32, scope: !195)
!203 = !DILocalVariable(name: "max", arg: 3, scope: !195, file: !146, line: 65, type: !83)
!204 = !DILocation(line: 65, column: 47, scope: !195)
!205 = !DILocalVariable(name: "factor", arg: 4, scope: !195, file: !146, line: 65, type: !83)
!206 = !DILocation(line: 65, column: 62, scope: !195)
!207 = !DILocation(line: 68, column: 29, scope: !195)
!208 = !DILocation(line: 68, column: 16, scope: !195)
!209 = !DILocation(line: 68, column: 21, scope: !195)
!210 = !DILocation(line: 68, column: 27, scope: !195)
!211 = !DILocation(line: 68, column: 5, scope: !195)
!212 = !DILocation(line: 68, column: 10, scope: !195)
!213 = !DILocation(line: 68, column: 14, scope: !195)
!214 = !DILocation(line: 69, column: 29, scope: !195)
!215 = !DILocation(line: 69, column: 5, scope: !195)
!216 = !DILocation(line: 69, column: 10, scope: !195)
!217 = !DILocation(line: 69, column: 27, scope: !195)
!218 = !DILocation(line: 70, column: 29, scope: !195)
!219 = !DILocation(line: 70, column: 5, scope: !195)
!220 = !DILocation(line: 70, column: 10, scope: !195)
!221 = !DILocation(line: 70, column: 27, scope: !195)
!222 = !DILocation(line: 72, column: 1, scope: !195)
!223 = distinct !DISubprogram(name: "bounded_mpmc_enq", scope: !74, file: !74, line: 75, type: !224, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!224 = !DISubroutineType(types: !225)
!225 = !{!226, !227, !19}
!226 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !73, size: 64)
!228 = !DILocalVariable(name: "q", arg: 1, scope: !223, file: !74, line: 75, type: !227)
!229 = !DILocation(line: 75, column: 34, scope: !223)
!230 = !DILocalVariable(name: "v", arg: 2, scope: !223, file: !74, line: 75, type: !19)
!231 = !DILocation(line: 75, column: 43, scope: !223)
!232 = !DILocalVariable(name: "curr", scope: !223, file: !74, line: 77, type: !83)
!233 = !DILocation(line: 77, column: 15, scope: !223)
!234 = !DILocalVariable(name: "next", scope: !223, file: !74, line: 77, type: !83)
!235 = !DILocation(line: 77, column: 21, scope: !223)
!236 = !DILocation(line: 80, column: 32, scope: !223)
!237 = !DILocation(line: 80, column: 35, scope: !223)
!238 = !DILocation(line: 80, column: 12, scope: !223)
!239 = !DILocation(line: 80, column: 10, scope: !223)
!240 = !DILocation(line: 81, column: 9, scope: !241)
!241 = distinct !DILexicalBlock(scope: !223, file: !74, line: 81, column: 9)
!242 = !DILocation(line: 81, column: 36, scope: !241)
!243 = !DILocation(line: 81, column: 39, scope: !241)
!244 = !DILocation(line: 81, column: 16, scope: !241)
!245 = !DILocation(line: 81, column: 14, scope: !241)
!246 = !DILocation(line: 81, column: 49, scope: !241)
!247 = !DILocation(line: 81, column: 52, scope: !241)
!248 = !DILocation(line: 81, column: 46, scope: !241)
!249 = !DILocation(line: 81, column: 9, scope: !223)
!250 = !DILocation(line: 82, column: 9, scope: !251)
!251 = distinct !DILexicalBlock(scope: !241, file: !74, line: 81, column: 58)
!252 = !DILocation(line: 84, column: 12, scope: !223)
!253 = !DILocation(line: 84, column: 17, scope: !223)
!254 = !DILocation(line: 84, column: 10, scope: !223)
!255 = !DILocation(line: 85, column: 32, scope: !256)
!256 = distinct !DILexicalBlock(scope: !223, file: !74, line: 85, column: 9)
!257 = !DILocation(line: 85, column: 35, scope: !256)
!258 = !DILocation(line: 85, column: 42, scope: !256)
!259 = !DILocation(line: 85, column: 48, scope: !256)
!260 = !DILocation(line: 85, column: 9, scope: !256)
!261 = !DILocation(line: 85, column: 57, scope: !256)
!262 = !DILocation(line: 85, column: 54, scope: !256)
!263 = !DILocation(line: 85, column: 9, scope: !223)
!264 = !DILocation(line: 86, column: 9, scope: !265)
!265 = distinct !DILexicalBlock(scope: !256, file: !74, line: 85, column: 63)
!266 = !DILocation(line: 89, column: 30, scope: !223)
!267 = !DILocation(line: 89, column: 5, scope: !223)
!268 = !DILocation(line: 89, column: 8, scope: !223)
!269 = !DILocation(line: 89, column: 12, scope: !223)
!270 = !DILocation(line: 89, column: 19, scope: !223)
!271 = !DILocation(line: 89, column: 22, scope: !223)
!272 = !DILocation(line: 89, column: 17, scope: !223)
!273 = !DILocation(line: 89, column: 28, scope: !223)
!274 = !DILocation(line: 92, column: 29, scope: !223)
!275 = !DILocation(line: 92, column: 32, scope: !223)
!276 = !DILocation(line: 92, column: 39, scope: !223)
!277 = !DILocation(line: 92, column: 5, scope: !223)
!278 = !DILocation(line: 93, column: 26, scope: !223)
!279 = !DILocation(line: 93, column: 29, scope: !223)
!280 = !DILocation(line: 93, column: 36, scope: !223)
!281 = !DILocation(line: 93, column: 5, scope: !223)
!282 = !DILocation(line: 95, column: 5, scope: !223)
!283 = !DILocation(line: 96, column: 1, scope: !223)
!284 = distinct !DISubprogram(name: "verification_ignore", scope: !285, file: !285, line: 118, type: !286, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!285 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!286 = !DISubroutineType(types: !287)
!287 = !{null}
!288 = !DILocation(line: 120, column: 1, scope: !284)
!289 = distinct !DISubprogram(name: "xbo_reset", scope: !146, file: !146, line: 106, type: !290, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!290 = !DISubroutineType(types: !291)
!291 = !{null, !198}
!292 = !DILocalVariable(name: "xbo", arg: 1, scope: !289, file: !146, line: 106, type: !198)
!293 = !DILocation(line: 106, column: 18, scope: !289)
!294 = !DILocation(line: 109, column: 18, scope: !289)
!295 = !DILocation(line: 109, column: 23, scope: !289)
!296 = !DILocation(line: 109, column: 5, scope: !289)
!297 = !DILocation(line: 109, column: 10, scope: !289)
!298 = !DILocation(line: 109, column: 16, scope: !289)
!299 = !DILocation(line: 111, column: 1, scope: !289)
!300 = distinct !DISubprogram(name: "reader", scope: !27, file: !27, line: 74, type: !135, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !137)
!301 = !DILocalVariable(name: "arg", arg: 1, scope: !300, file: !27, line: 74, type: !19)
!302 = !DILocation(line: 74, column: 14, scope: !300)
!303 = !DILocalVariable(name: "tid", scope: !300, file: !27, line: 76, type: !14)
!304 = !DILocation(line: 76, column: 16, scope: !300)
!305 = !DILocation(line: 76, column: 34, scope: !300)
!306 = !DILocation(line: 76, column: 22, scope: !300)
!307 = !DILocation(line: 77, column: 5, scope: !300)
!308 = !DILocation(line: 77, column: 5, scope: !309)
!309 = distinct !DILexicalBlock(scope: !300, file: !27, line: 77, column: 5)
!310 = !DILocation(line: 77, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !309, file: !27, line: 77, column: 5)
!312 = !DILocation(line: 77, column: 5, scope: !313)
!313 = distinct !DILexicalBlock(scope: !311, file: !27, line: 77, column: 5)
!314 = !DILocalVariable(name: "xbo", scope: !300, file: !27, line: 79, type: !145)
!315 = !DILocation(line: 79, column: 11, scope: !300)
!316 = !DILocation(line: 80, column: 5, scope: !300)
!317 = !DILocation(line: 82, column: 5, scope: !300)
!318 = !DILocalVariable(name: "r", scope: !319, file: !27, line: 83, type: !19)
!319 = distinct !DILexicalBlock(scope: !300, file: !27, line: 82, column: 8)
!320 = !DILocation(line: 83, column: 15, scope: !319)
!321 = !DILocation(line: 84, column: 13, scope: !322)
!322 = distinct !DILexicalBlock(scope: !319, file: !27, line: 84, column: 13)
!323 = !DILocation(line: 84, column: 44, scope: !322)
!324 = !DILocation(line: 84, column: 13, scope: !319)
!325 = !DILocalVariable(name: "idx", scope: !326, file: !27, line: 85, type: !83)
!326 = distinct !DILexicalBlock(scope: !322, file: !27, line: 84, column: 65)
!327 = !DILocation(line: 85, column: 23, scope: !326)
!328 = !DILocation(line: 85, column: 29, scope: !326)
!329 = !DILocation(line: 86, column: 13, scope: !330)
!330 = distinct !DILexicalBlock(scope: !331, file: !27, line: 86, column: 13)
!331 = distinct !DILexicalBlock(scope: !326, file: !27, line: 86, column: 13)
!332 = !DILocation(line: 86, column: 13, scope: !331)
!333 = !DILocation(line: 87, column: 38, scope: !326)
!334 = !DILocation(line: 87, column: 26, scope: !326)
!335 = !DILocation(line: 87, column: 19, scope: !326)
!336 = !DILocation(line: 87, column: 13, scope: !326)
!337 = !DILocation(line: 87, column: 24, scope: !326)
!338 = !DILocation(line: 88, column: 13, scope: !339)
!339 = distinct !DILexicalBlock(scope: !340, file: !27, line: 88, column: 13)
!340 = distinct !DILexicalBlock(scope: !326, file: !27, line: 88, column: 13)
!341 = !DILocation(line: 88, column: 13, scope: !340)
!342 = !DILocation(line: 89, column: 9, scope: !326)
!343 = !DILocation(line: 91, column: 13, scope: !344)
!344 = distinct !DILexicalBlock(scope: !322, file: !27, line: 89, column: 16)
!345 = !DILocation(line: 93, column: 9, scope: !319)
!346 = !DILocation(line: 94, column: 5, scope: !319)
!347 = !DILocation(line: 94, column: 14, scope: !300)
!348 = !DILocation(line: 94, column: 42, scope: !300)
!349 = distinct !{!349, !317, !350, !187}
!350 = !DILocation(line: 94, column: 57, scope: !300)
!351 = !DILocation(line: 96, column: 5, scope: !300)
!352 = distinct !DISubprogram(name: "bounded_mpmc_deq", scope: !74, file: !74, line: 111, type: !353, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!353 = !DISubroutineType(types: !354)
!354 = !{!226, !227, !92}
!355 = !DILocalVariable(name: "q", arg: 1, scope: !352, file: !74, line: 111, type: !227)
!356 = !DILocation(line: 111, column: 34, scope: !352)
!357 = !DILocalVariable(name: "v", arg: 2, scope: !352, file: !74, line: 111, type: !92)
!358 = !DILocation(line: 111, column: 44, scope: !352)
!359 = !DILocalVariable(name: "curr", scope: !352, file: !74, line: 113, type: !83)
!360 = !DILocation(line: 113, column: 15, scope: !352)
!361 = !DILocalVariable(name: "next", scope: !352, file: !74, line: 113, type: !83)
!362 = !DILocation(line: 113, column: 21, scope: !352)
!363 = !DILocation(line: 116, column: 32, scope: !352)
!364 = !DILocation(line: 116, column: 35, scope: !352)
!365 = !DILocation(line: 116, column: 12, scope: !352)
!366 = !DILocation(line: 116, column: 10, scope: !352)
!367 = !DILocation(line: 117, column: 12, scope: !352)
!368 = !DILocation(line: 117, column: 17, scope: !352)
!369 = !DILocation(line: 117, column: 10, scope: !352)
!370 = !DILocation(line: 118, column: 9, scope: !371)
!371 = distinct !DILexicalBlock(scope: !352, file: !74, line: 118, column: 9)
!372 = !DILocation(line: 118, column: 37, scope: !371)
!373 = !DILocation(line: 118, column: 40, scope: !371)
!374 = !DILocation(line: 118, column: 17, scope: !371)
!375 = !DILocation(line: 118, column: 14, scope: !371)
!376 = !DILocation(line: 118, column: 9, scope: !352)
!377 = !DILocation(line: 119, column: 9, scope: !378)
!378 = distinct !DILexicalBlock(scope: !371, file: !74, line: 118, column: 48)
!379 = !DILocation(line: 121, column: 32, scope: !380)
!380 = distinct !DILexicalBlock(scope: !352, file: !74, line: 121, column: 9)
!381 = !DILocation(line: 121, column: 35, scope: !380)
!382 = !DILocation(line: 121, column: 42, scope: !380)
!383 = !DILocation(line: 121, column: 48, scope: !380)
!384 = !DILocation(line: 121, column: 9, scope: !380)
!385 = !DILocation(line: 121, column: 57, scope: !380)
!386 = !DILocation(line: 121, column: 54, scope: !380)
!387 = !DILocation(line: 121, column: 9, scope: !352)
!388 = !DILocation(line: 122, column: 9, scope: !389)
!389 = distinct !DILexicalBlock(scope: !380, file: !74, line: 121, column: 63)
!390 = !DILocation(line: 125, column: 10, scope: !352)
!391 = !DILocation(line: 125, column: 13, scope: !352)
!392 = !DILocation(line: 125, column: 17, scope: !352)
!393 = !DILocation(line: 125, column: 24, scope: !352)
!394 = !DILocation(line: 125, column: 27, scope: !352)
!395 = !DILocation(line: 125, column: 22, scope: !352)
!396 = !DILocation(line: 125, column: 6, scope: !352)
!397 = !DILocation(line: 125, column: 8, scope: !352)
!398 = !DILocation(line: 128, column: 29, scope: !352)
!399 = !DILocation(line: 128, column: 32, scope: !352)
!400 = !DILocation(line: 128, column: 39, scope: !352)
!401 = !DILocation(line: 128, column: 5, scope: !352)
!402 = !DILocation(line: 129, column: 26, scope: !352)
!403 = !DILocation(line: 129, column: 29, scope: !352)
!404 = !DILocation(line: 129, column: 36, scope: !352)
!405 = !DILocation(line: 129, column: 5, scope: !352)
!406 = !DILocation(line: 131, column: 5, scope: !352)
!407 = !DILocation(line: 132, column: 1, scope: !352)
!408 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !409, file: !409, line: 2517, type: !410, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!409 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!410 = !DISubroutineType(types: !411)
!411 = !{!83, !412}
!412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 64)
!413 = !DILocalVariable(name: "a", arg: 1, scope: !408, file: !409, line: 2517, type: !412)
!414 = !DILocation(line: 2517, column: 36, scope: !408)
!415 = !DILocation(line: 2519, column: 34, scope: !408)
!416 = !DILocation(line: 2519, column: 12, scope: !408)
!417 = !DILocation(line: 2519, column: 5, scope: !408)
!418 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !419, file: !419, line: 102, type: !420, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!419 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!420 = !DISubroutineType(types: !421)
!421 = !{!83, !422}
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !423, size: 64)
!423 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !78)
!424 = !DILocalVariable(name: "a", arg: 1, scope: !418, file: !419, line: 102, type: !422)
!425 = !DILocation(line: 102, column: 39, scope: !418)
!426 = !DILocalVariable(name: "val", scope: !418, file: !419, line: 104, type: !83)
!427 = !DILocation(line: 104, column: 15, scope: !418)
!428 = !DILocation(line: 107, column: 32, scope: !418)
!429 = !DILocation(line: 107, column: 35, scope: !418)
!430 = !DILocation(line: 105, column: 5, scope: !418)
!431 = !{i64 650799}
!432 = !DILocation(line: 109, column: 12, scope: !418)
!433 = !DILocation(line: 109, column: 5, scope: !418)
!434 = distinct !DISubprogram(name: "main", scope: !27, file: !27, line: 100, type: !435, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !137)
!435 = !DISubroutineType(types: !436)
!436 = !{!437}
!437 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!438 = !DILocation(line: 102, column: 5, scope: !434)
!439 = !DILocalVariable(name: "t", scope: !434, file: !27, line: 104, type: !440)
!440 = !DICompositeType(tag: DW_TAG_array_type, baseType: !441, size: 256, elements: !443)
!441 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !442, line: 27, baseType: !18)
!442 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!443 = !{!444}
!444 = !DISubrange(count: 4)
!445 = !DILocation(line: 104, column: 15, scope: !434)
!446 = !DILocalVariable(name: "i", scope: !447, file: !27, line: 106, type: !14)
!447 = distinct !DILexicalBlock(scope: !434, file: !27, line: 106, column: 5)
!448 = !DILocation(line: 106, column: 21, scope: !447)
!449 = !DILocation(line: 106, column: 10, scope: !447)
!450 = !DILocation(line: 106, column: 28, scope: !451)
!451 = distinct !DILexicalBlock(scope: !447, file: !27, line: 106, column: 5)
!452 = !DILocation(line: 106, column: 30, scope: !451)
!453 = !DILocation(line: 106, column: 5, scope: !447)
!454 = !DILocation(line: 107, column: 33, scope: !455)
!455 = distinct !DILexicalBlock(scope: !451, file: !27, line: 106, column: 47)
!456 = !DILocation(line: 107, column: 31, scope: !455)
!457 = !DILocation(line: 107, column: 56, scope: !455)
!458 = !DILocation(line: 107, column: 48, scope: !455)
!459 = !DILocation(line: 107, column: 15, scope: !455)
!460 = !DILocation(line: 108, column: 5, scope: !455)
!461 = !DILocation(line: 106, column: 43, scope: !451)
!462 = !DILocation(line: 106, column: 5, scope: !451)
!463 = distinct !{!463, !453, !464, !187}
!464 = !DILocation(line: 108, column: 5, scope: !447)
!465 = !DILocalVariable(name: "i", scope: !466, file: !27, line: 109, type: !14)
!466 = distinct !DILexicalBlock(scope: !434, file: !27, line: 109, column: 5)
!467 = !DILocation(line: 109, column: 21, scope: !466)
!468 = !DILocation(line: 109, column: 10, scope: !466)
!469 = !DILocation(line: 109, column: 28, scope: !470)
!470 = distinct !DILexicalBlock(scope: !466, file: !27, line: 109, column: 5)
!471 = !DILocation(line: 109, column: 30, scope: !470)
!472 = !DILocation(line: 109, column: 5, scope: !466)
!473 = !DILocation(line: 110, column: 44, scope: !474)
!474 = distinct !DILexicalBlock(scope: !470, file: !27, line: 109, column: 47)
!475 = !DILocation(line: 110, column: 42, scope: !474)
!476 = !DILocation(line: 110, column: 31, scope: !474)
!477 = !DILocation(line: 110, column: 67, scope: !474)
!478 = !DILocation(line: 110, column: 59, scope: !474)
!479 = !DILocation(line: 110, column: 15, scope: !474)
!480 = !DILocation(line: 111, column: 5, scope: !474)
!481 = !DILocation(line: 109, column: 43, scope: !470)
!482 = !DILocation(line: 109, column: 5, scope: !470)
!483 = distinct !{!483, !472, !484, !187}
!484 = !DILocation(line: 111, column: 5, scope: !466)
!485 = !DILocalVariable(name: "i", scope: !486, file: !27, line: 113, type: !14)
!486 = distinct !DILexicalBlock(scope: !434, file: !27, line: 113, column: 5)
!487 = !DILocation(line: 113, column: 21, scope: !486)
!488 = !DILocation(line: 113, column: 10, scope: !486)
!489 = !DILocation(line: 113, column: 28, scope: !490)
!490 = distinct !DILexicalBlock(scope: !486, file: !27, line: 113, column: 5)
!491 = !DILocation(line: 113, column: 30, scope: !490)
!492 = !DILocation(line: 113, column: 5, scope: !486)
!493 = !DILocation(line: 114, column: 30, scope: !494)
!494 = distinct !DILexicalBlock(scope: !490, file: !27, line: 113, column: 47)
!495 = !DILocation(line: 114, column: 28, scope: !494)
!496 = !DILocation(line: 114, column: 15, scope: !494)
!497 = !DILocation(line: 115, column: 5, scope: !494)
!498 = !DILocation(line: 113, column: 43, scope: !490)
!499 = !DILocation(line: 113, column: 5, scope: !490)
!500 = distinct !{!500, !492, !501, !187}
!501 = !DILocation(line: 115, column: 5, scope: !486)
!502 = !DILocalVariable(name: "found", scope: !434, file: !27, line: 118, type: !437)
!503 = !DILocation(line: 118, column: 9, scope: !434)
!504 = !DILocalVariable(name: "i", scope: !505, file: !27, line: 119, type: !437)
!505 = distinct !DILexicalBlock(scope: !434, file: !27, line: 119, column: 5)
!506 = !DILocation(line: 119, column: 14, scope: !505)
!507 = !DILocation(line: 119, column: 10, scope: !505)
!508 = !DILocation(line: 119, column: 21, scope: !509)
!509 = distinct !DILexicalBlock(scope: !505, file: !27, line: 119, column: 5)
!510 = !DILocation(line: 119, column: 23, scope: !509)
!511 = !DILocation(line: 119, column: 5, scope: !505)
!512 = !DILocalVariable(name: "j", scope: !513, file: !27, line: 120, type: !437)
!513 = distinct !DILexicalBlock(scope: !514, file: !27, line: 120, column: 9)
!514 = distinct !DILexicalBlock(scope: !509, file: !27, line: 119, column: 44)
!515 = !DILocation(line: 120, column: 18, scope: !513)
!516 = !DILocation(line: 120, column: 14, scope: !513)
!517 = !DILocation(line: 120, column: 25, scope: !518)
!518 = distinct !DILexicalBlock(scope: !513, file: !27, line: 120, column: 9)
!519 = !DILocation(line: 120, column: 27, scope: !518)
!520 = !DILocation(line: 120, column: 9, scope: !513)
!521 = !DILocation(line: 121, column: 23, scope: !522)
!522 = distinct !DILexicalBlock(scope: !523, file: !27, line: 121, column: 17)
!523 = distinct !DILexicalBlock(scope: !518, file: !27, line: 120, column: 48)
!524 = !DILocation(line: 121, column: 17, scope: !522)
!525 = !DILocation(line: 121, column: 35, scope: !522)
!526 = !DILocation(line: 121, column: 29, scope: !522)
!527 = !DILocation(line: 121, column: 26, scope: !522)
!528 = !DILocation(line: 121, column: 17, scope: !523)
!529 = !DILocation(line: 122, column: 23, scope: !530)
!530 = distinct !DILexicalBlock(scope: !522, file: !27, line: 121, column: 39)
!531 = !DILocation(line: 122, column: 17, scope: !530)
!532 = !DILocation(line: 122, column: 26, scope: !530)
!533 = !DILocation(line: 123, column: 22, scope: !530)
!534 = !DILocation(line: 124, column: 17, scope: !530)
!535 = !DILocation(line: 126, column: 9, scope: !523)
!536 = !DILocation(line: 120, column: 44, scope: !518)
!537 = !DILocation(line: 120, column: 9, scope: !518)
!538 = distinct !{!538, !520, !539, !187}
!539 = !DILocation(line: 126, column: 9, scope: !513)
!540 = !DILocation(line: 127, column: 5, scope: !514)
!541 = !DILocation(line: 119, column: 40, scope: !509)
!542 = !DILocation(line: 119, column: 5, scope: !509)
!543 = distinct !{!543, !511, !544, !187}
!544 = !DILocation(line: 127, column: 5, scope: !505)
!545 = !DILocation(line: 128, column: 5, scope: !546)
!546 = distinct !DILexicalBlock(scope: !547, file: !27, line: 128, column: 5)
!547 = distinct !DILexicalBlock(scope: !434, file: !27, line: 128, column: 5)
!548 = !DILocation(line: 128, column: 5, scope: !547)
!549 = !DILocalVariable(name: "x", scope: !434, file: !27, line: 129, type: !83)
!550 = !DILocation(line: 129, column: 15, scope: !434)
!551 = !DILocation(line: 129, column: 19, scope: !434)
!552 = !DILocation(line: 130, column: 5, scope: !553)
!553 = distinct !DILexicalBlock(scope: !554, file: !27, line: 130, column: 5)
!554 = distinct !DILexicalBlock(scope: !434, file: !27, line: 130, column: 5)
!555 = !DILocation(line: 130, column: 5, scope: !554)
!556 = !DILocalVariable(name: "r", scope: !434, file: !27, line: 132, type: !19)
!557 = !DILocation(line: 132, column: 11, scope: !434)
!558 = !DILocalVariable(name: "ret", scope: !434, file: !27, line: 133, type: !226)
!559 = !DILocation(line: 133, column: 19, scope: !434)
!560 = !DILocation(line: 133, column: 25, scope: !434)
!561 = !DILocation(line: 134, column: 5, scope: !562)
!562 = distinct !DILexicalBlock(scope: !563, file: !27, line: 134, column: 5)
!563 = distinct !DILexicalBlock(scope: !434, file: !27, line: 134, column: 5)
!564 = !DILocation(line: 134, column: 5, scope: !563)
!565 = !DILocation(line: 136, column: 5, scope: !434)
!566 = !DILocation(line: 136, column: 5, scope: !567)
!567 = distinct !DILexicalBlock(scope: !434, file: !27, line: 136, column: 5)
!568 = !DILocation(line: 136, column: 5, scope: !569)
!569 = distinct !DILexicalBlock(scope: !567, file: !27, line: 136, column: 5)
!570 = !DILocation(line: 136, column: 5, scope: !571)
!571 = distinct !DILexicalBlock(scope: !569, file: !27, line: 136, column: 5)
!572 = !DILocation(line: 136, column: 5, scope: !573)
!573 = distinct !DILexicalBlock(scope: !571, file: !27, line: 136, column: 5)
!574 = !DILocation(line: 136, column: 5, scope: !575)
!575 = distinct !DILexicalBlock(scope: !573, file: !27, line: 136, column: 5)
!576 = !DILocation(line: 138, column: 5, scope: !434)
!577 = distinct !DISubprogram(name: "bounded_mpmc_init", scope: !74, file: !74, line: 50, type: !578, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!578 = !DISubroutineType(types: !579)
!579 = !{null, !227, !92, !83}
!580 = !DILocalVariable(name: "q", arg: 1, scope: !577, file: !74, line: 50, type: !227)
!581 = !DILocation(line: 50, column: 35, scope: !577)
!582 = !DILocalVariable(name: "b", arg: 2, scope: !577, file: !74, line: 50, type: !92)
!583 = !DILocation(line: 50, column: 45, scope: !577)
!584 = !DILocalVariable(name: "s", arg: 3, scope: !577, file: !74, line: 50, type: !83)
!585 = !DILocation(line: 50, column: 58, scope: !577)
!586 = !DILocation(line: 52, column: 5, scope: !587)
!587 = distinct !DILexicalBlock(scope: !588, file: !74, line: 52, column: 5)
!588 = distinct !DILexicalBlock(scope: !577, file: !74, line: 52, column: 5)
!589 = !DILocation(line: 52, column: 5, scope: !588)
!590 = !DILocation(line: 53, column: 5, scope: !591)
!591 = distinct !DILexicalBlock(scope: !592, file: !74, line: 53, column: 5)
!592 = distinct !DILexicalBlock(scope: !577, file: !74, line: 53, column: 5)
!593 = !DILocation(line: 53, column: 5, scope: !592)
!594 = !DILocation(line: 55, column: 15, scope: !577)
!595 = !DILocation(line: 55, column: 5, scope: !577)
!596 = !DILocation(line: 55, column: 8, scope: !577)
!597 = !DILocation(line: 55, column: 13, scope: !577)
!598 = !DILocation(line: 56, column: 15, scope: !577)
!599 = !DILocation(line: 56, column: 5, scope: !577)
!600 = !DILocation(line: 56, column: 8, scope: !577)
!601 = !DILocation(line: 56, column: 13, scope: !577)
!602 = !DILocation(line: 57, column: 21, scope: !577)
!603 = !DILocation(line: 57, column: 24, scope: !577)
!604 = !DILocation(line: 57, column: 5, scope: !577)
!605 = !DILocation(line: 58, column: 21, scope: !577)
!606 = !DILocation(line: 58, column: 24, scope: !577)
!607 = !DILocation(line: 58, column: 5, scope: !577)
!608 = !DILocation(line: 59, column: 21, scope: !577)
!609 = !DILocation(line: 59, column: 24, scope: !577)
!610 = !DILocation(line: 59, column: 5, scope: !577)
!611 = !DILocation(line: 60, column: 21, scope: !577)
!612 = !DILocation(line: 60, column: 24, scope: !577)
!613 = !DILocation(line: 60, column: 5, scope: !577)
!614 = !DILocation(line: 61, column: 1, scope: !577)
!615 = distinct !DISubprogram(name: "vatomic32_read", scope: !419, file: !419, line: 70, type: !420, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!616 = !DILocalVariable(name: "a", arg: 1, scope: !615, file: !419, line: 70, type: !422)
!617 = !DILocation(line: 70, column: 35, scope: !615)
!618 = !DILocalVariable(name: "val", scope: !615, file: !419, line: 72, type: !83)
!619 = !DILocation(line: 72, column: 15, scope: !615)
!620 = !DILocation(line: 75, column: 32, scope: !615)
!621 = !DILocation(line: 75, column: 35, scope: !615)
!622 = !DILocation(line: 73, column: 5, scope: !615)
!623 = !{i64 649795}
!624 = !DILocation(line: 77, column: 12, scope: !615)
!625 = !DILocation(line: 77, column: 5, scope: !615)
!626 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !419, file: !419, line: 86, type: !420, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!627 = !DILocalVariable(name: "a", arg: 1, scope: !626, file: !419, line: 86, type: !422)
!628 = !DILocation(line: 86, column: 39, scope: !626)
!629 = !DILocalVariable(name: "val", scope: !626, file: !419, line: 88, type: !83)
!630 = !DILocation(line: 88, column: 15, scope: !626)
!631 = !DILocation(line: 91, column: 32, scope: !626)
!632 = !DILocation(line: 91, column: 35, scope: !626)
!633 = !DILocation(line: 89, column: 5, scope: !626)
!634 = !{i64 650297}
!635 = !DILocation(line: 93, column: 12, scope: !626)
!636 = !DILocation(line: 93, column: 5, scope: !626)
!637 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rel", scope: !638, file: !638, line: 337, type: !639, scopeLine: 338, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!638 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!639 = !DISubroutineType(types: !640)
!640 = !{!83, !412, !83, !83}
!641 = !DILocalVariable(name: "a", arg: 1, scope: !637, file: !638, line: 337, type: !412)
!642 = !DILocation(line: 337, column: 36, scope: !637)
!643 = !DILocalVariable(name: "e", arg: 2, scope: !637, file: !638, line: 337, type: !83)
!644 = !DILocation(line: 337, column: 49, scope: !637)
!645 = !DILocalVariable(name: "v", arg: 3, scope: !637, file: !638, line: 337, type: !83)
!646 = !DILocation(line: 337, column: 62, scope: !637)
!647 = !DILocalVariable(name: "oldv", scope: !637, file: !638, line: 339, type: !83)
!648 = !DILocation(line: 339, column: 15, scope: !637)
!649 = !DILocalVariable(name: "tmp", scope: !637, file: !638, line: 340, type: !83)
!650 = !DILocation(line: 340, column: 15, scope: !637)
!651 = !DILocation(line: 351, column: 22, scope: !637)
!652 = !DILocation(line: 351, column: 36, scope: !637)
!653 = !DILocation(line: 351, column: 48, scope: !637)
!654 = !DILocation(line: 351, column: 51, scope: !637)
!655 = !DILocation(line: 341, column: 5, scope: !637)
!656 = !{i64 716480, i64 716514, i64 716529, i64 716561, i64 716595, i64 716615, i64 716658, i64 716687}
!657 = !DILocation(line: 353, column: 12, scope: !637)
!658 = !DILocation(line: 353, column: 5, scope: !637)
!659 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !419, file: !419, line: 620, type: !660, scopeLine: 621, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!660 = !DISubroutineType(types: !661)
!661 = !{!83, !422, !83}
!662 = !DILocalVariable(name: "a", arg: 1, scope: !659, file: !419, line: 620, type: !422)
!663 = !DILocation(line: 620, column: 43, scope: !659)
!664 = !DILocalVariable(name: "v", arg: 2, scope: !659, file: !419, line: 620, type: !83)
!665 = !DILocation(line: 620, column: 56, scope: !659)
!666 = !DILocalVariable(name: "val", scope: !659, file: !419, line: 622, type: !83)
!667 = !DILocation(line: 622, column: 15, scope: !659)
!668 = !DILocation(line: 636, column: 21, scope: !659)
!669 = !DILocation(line: 636, column: 33, scope: !659)
!670 = !DILocation(line: 636, column: 36, scope: !659)
!671 = !DILocation(line: 623, column: 5, scope: !659)
!672 = !{i64 665680, i64 665712, i64 665745, i64 665765, i64 665782, i64 665803, i64 665818, i64 665834, i64 665866, i64 665900, i64 665920}
!673 = !DILocation(line: 638, column: 12, scope: !659)
!674 = !DILocation(line: 638, column: 5, scope: !659)
!675 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !419, file: !419, line: 228, type: !676, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!676 = !DISubroutineType(types: !677)
!677 = !{null, !412, !83}
!678 = !DILocalVariable(name: "a", arg: 1, scope: !675, file: !419, line: 228, type: !412)
!679 = !DILocation(line: 228, column: 34, scope: !675)
!680 = !DILocalVariable(name: "v", arg: 2, scope: !675, file: !419, line: 228, type: !83)
!681 = !DILocation(line: 228, column: 47, scope: !675)
!682 = !DILocation(line: 232, column: 32, scope: !675)
!683 = !DILocation(line: 232, column: 44, scope: !675)
!684 = !DILocation(line: 232, column: 47, scope: !675)
!685 = !DILocation(line: 230, column: 5, scope: !675)
!686 = !{i64 654713}
!687 = !DILocation(line: 234, column: 1, scope: !675)
!688 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !419, file: !419, line: 884, type: !660, scopeLine: 885, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!689 = !DILocalVariable(name: "a", arg: 1, scope: !688, file: !419, line: 884, type: !422)
!690 = !DILocation(line: 884, column: 43, scope: !688)
!691 = !DILocalVariable(name: "v", arg: 2, scope: !688, file: !419, line: 884, type: !83)
!692 = !DILocation(line: 884, column: 56, scope: !688)
!693 = !DILocalVariable(name: "val", scope: !688, file: !419, line: 886, type: !83)
!694 = !DILocation(line: 886, column: 15, scope: !688)
!695 = !DILocation(line: 900, column: 21, scope: !688)
!696 = !DILocation(line: 900, column: 33, scope: !688)
!697 = !DILocation(line: 900, column: 36, scope: !688)
!698 = !DILocation(line: 887, column: 5, scope: !688)
!699 = !{i64 672596, i64 672627, i64 672660, i64 672680, i64 672697, i64 672718, i64 672733, i64 672749, i64 672780, i64 672814, i64 672834}
!700 = !DILocation(line: 902, column: 12, scope: !688)
!701 = !DILocation(line: 902, column: 5, scope: !688)
!702 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !638, file: !638, line: 1389, type: !703, scopeLine: 1390, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!703 = !DISubroutineType(types: !704)
!704 = !{!83, !412, !83}
!705 = !DILocalVariable(name: "a", arg: 1, scope: !702, file: !638, line: 1389, type: !412)
!706 = !DILocation(line: 1389, column: 36, scope: !702)
!707 = !DILocalVariable(name: "v", arg: 2, scope: !702, file: !638, line: 1389, type: !83)
!708 = !DILocation(line: 1389, column: 49, scope: !702)
!709 = !DILocalVariable(name: "oldv", scope: !702, file: !638, line: 1391, type: !83)
!710 = !DILocation(line: 1391, column: 15, scope: !702)
!711 = !DILocalVariable(name: "tmp", scope: !702, file: !638, line: 1392, type: !83)
!712 = !DILocation(line: 1392, column: 15, scope: !702)
!713 = !DILocalVariable(name: "newv", scope: !702, file: !638, line: 1393, type: !83)
!714 = !DILocation(line: 1393, column: 15, scope: !702)
!715 = !DILocation(line: 1394, column: 5, scope: !702)
!716 = !DILocation(line: 1402, column: 19, scope: !702)
!717 = !DILocation(line: 1402, column: 22, scope: !702)
!718 = !{i64 747888, i64 747922, i64 747937, i64 747969, i64 748011, i64 748052}
!719 = !DILocation(line: 1405, column: 12, scope: !702)
!720 = !DILocation(line: 1405, column: 5, scope: !702)
!721 = distinct !DISubprogram(name: "vatomic32_init", scope: !409, file: !409, line: 4190, type: !676, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!722 = !DILocalVariable(name: "a", arg: 1, scope: !721, file: !409, line: 4190, type: !412)
!723 = !DILocation(line: 4190, column: 29, scope: !721)
!724 = !DILocalVariable(name: "v", arg: 2, scope: !721, file: !409, line: 4190, type: !83)
!725 = !DILocation(line: 4190, column: 42, scope: !721)
!726 = !DILocation(line: 4192, column: 21, scope: !721)
!727 = !DILocation(line: 4192, column: 24, scope: !721)
!728 = !DILocation(line: 4192, column: 5, scope: !721)
!729 = !DILocation(line: 4193, column: 1, scope: !721)
!730 = distinct !DISubprogram(name: "vatomic32_write", scope: !419, file: !419, line: 214, type: !676, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !137)
!731 = !DILocalVariable(name: "a", arg: 1, scope: !730, file: !419, line: 214, type: !412)
!732 = !DILocation(line: 214, column: 30, scope: !730)
!733 = !DILocalVariable(name: "v", arg: 2, scope: !730, file: !419, line: 214, type: !83)
!734 = !DILocation(line: 214, column: 43, scope: !730)
!735 = !DILocation(line: 218, column: 32, scope: !730)
!736 = !DILocation(line: 218, column: 44, scope: !730)
!737 = !DILocation(line: 218, column: 47, scope: !730)
!738 = !DILocation(line: 216, column: 5, scope: !730)
!739 = !{i64 654243}
!740 = !DILocation(line: 220, column: 1, scope: !730)
