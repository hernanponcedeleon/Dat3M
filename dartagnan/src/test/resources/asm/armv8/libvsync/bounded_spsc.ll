; ModuleID = '/opt/libvsync/test/queue/bounded_spsc.c'
source_filename = "/opt/libvsync/test/queue/bounded_spsc.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.bounded_spsc_t = type { ptr, %struct.vatomic32_s, %struct.vatomic32_s, i32 }
%struct.vatomic32_s = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.run_info_t = type { i64, i64, i8, ptr }
%struct.cpu_set_t = type { [16 x i64] }

@g_points = dso_local global [3 x ptr] zeroinitializer, align 8, !dbg !0
@g_queue = dso_local global %struct.bounded_spsc_t zeroinitializer, align 8, !dbg !95
@.str = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1, !dbg !56
@.str.1 = private unnamed_addr constant [40 x i8] c"/opt/libvsync/test/queue/bounded_spsc.c\00", align 1, !dbg !62
@__PRETTY_FUNCTION__.run = private unnamed_addr constant [18 x i8] c"void *run(void *)\00", align 1, !dbg !67
@.str.2 = private unnamed_addr constant [14 x i8] c"point->x == 1\00", align 1, !dbg !73
@.str.3 = private unnamed_addr constant [21 x i8] c"0 && \22dequeued NULL\22\00", align 1, !dbg !78
@g_buf = dso_local global [2 x ptr] zeroinitializer, align 8, !dbg !90
@.str.4 = private unnamed_addr constant [25 x i8] c"0 && \22allocation failed\22\00", align 1, !dbg !80
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !85
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !111
@.str.5 = private unnamed_addr constant [10 x i8] c"q == NULL\00", align 1, !dbg !113
@.str.6 = private unnamed_addr constant [17 x i8] c"q && \22q == NULL\22\00", align 1, !dbg !118
@.str.7 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_spsc.h\00", align 1, !dbg !123
@__PRETTY_FUNCTION__.bounded_spsc_enq = private unnamed_addr constant [57 x i8] c"bounded_ret_t bounded_spsc_enq(bounded_spsc_t *, void *)\00", align 1, !dbg !128
@.str.8 = private unnamed_addr constant [10 x i8] c"v == NULL\00", align 1, !dbg !133
@.str.9 = private unnamed_addr constant [17 x i8] c"v && \22v == NULL\22\00", align 1, !dbg !135
@__PRETTY_FUNCTION__.bounded_spsc_deq = private unnamed_addr constant [58 x i8] c"bounded_ret_t bounded_spsc_deq(bounded_spsc_t *, void **)\00", align 1, !dbg !137
@.str.10 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !142
@.str.11 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !145
@__PRETTY_FUNCTION__.bounded_spsc_init = private unnamed_addr constant [61 x i8] c"void bounded_spsc_init(bounded_spsc_t *, void **, vuint32_t)\00", align 1, !dbg !150
@.str.12 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !155
@.str.13 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !160
@g_go = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !178
@.str.14 = private unnamed_addr constant [30 x i8] c"0 && \22failed to set affinity\22\00", align 1, !dbg !165
@.str.15 = private unnamed_addr constant [50 x i8] c"/opt/libvsync/test/include/test/thread_launcher.h\00", align 1, !dbg !170
@__PRETTY_FUNCTION__.set_cpu_affinity = private unnamed_addr constant [31 x i8] c"void set_cpu_affinity(vsize_t)\00", align 1, !dbg !175

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !191 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !193, !DIExpression(), !194)
    #dbg_declare(ptr %3, !195, !DIExpression(), !196)
  %9 = load ptr, ptr %2, align 8, !dbg !197
  %10 = ptrtoint ptr %9 to i64, !dbg !198
  store i64 %10, ptr %3, align 8, !dbg !196
  %11 = load i64, ptr %3, align 8, !dbg !199
  %12 = icmp eq i64 %11, 0, !dbg !201
  br i1 %12, label %13, label %35, !dbg !202

13:                                               ; preds = %1
    #dbg_declare(ptr %4, !203, !DIExpression(), !206)
  store i64 0, ptr %4, align 8, !dbg !206
  br label %14, !dbg !207

14:                                               ; preds = %31, %13
  %15 = load i64, ptr %4, align 8, !dbg !208
  %16 = icmp ult i64 %15, 3, !dbg !210
  br i1 %16, label %17, label %34, !dbg !211

17:                                               ; preds = %14
    #dbg_declare(ptr %5, !212, !DIExpression(), !214)
  %18 = load i64, ptr %4, align 8, !dbg !215
  %19 = getelementptr inbounds [3 x ptr], ptr @g_points, i64 0, i64 %18, !dbg !216
  %20 = load ptr, ptr %19, align 8, !dbg !216
  store ptr %20, ptr %5, align 8, !dbg !214
  %21 = load ptr, ptr %5, align 8, !dbg !217
  %22 = getelementptr inbounds %struct.point_s, ptr %21, i32 0, i32 0, !dbg !218
  store i32 1, ptr %22, align 4, !dbg !219
  %23 = load ptr, ptr %5, align 8, !dbg !220
  %24 = getelementptr inbounds %struct.point_s, ptr %23, i32 0, i32 1, !dbg !221
  store i32 1, ptr %24, align 4, !dbg !222
  br label %25, !dbg !223

25:                                               ; preds = %29, %17
  %26 = load ptr, ptr %5, align 8, !dbg !223
  %27 = call i32 @bounded_spsc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !223
  %28 = icmp ne i32 %27, 0, !dbg !223
  br i1 %28, label %29, label %30, !dbg !223

29:                                               ; preds = %25
  br label %25, !dbg !223, !llvm.loop !224

30:                                               ; preds = %25
  br label %31, !dbg !227

31:                                               ; preds = %30
  %32 = load i64, ptr %4, align 8, !dbg !228
  %33 = add i64 %32, 1, !dbg !228
  store i64 %33, ptr %4, align 8, !dbg !228
  br label %14, !dbg !229, !llvm.loop !230

34:                                               ; preds = %14
  br label %73, !dbg !232

35:                                               ; preds = %1
    #dbg_declare(ptr %6, !233, !DIExpression(), !237)
  store i32 0, ptr %6, align 4, !dbg !237
  br label %36, !dbg !238

36:                                               ; preds = %69, %35
  %37 = load i32, ptr %6, align 4, !dbg !239
  %38 = icmp slt i32 %37, 3, !dbg !241
  br i1 %38, label %39, label %72, !dbg !242

39:                                               ; preds = %36
    #dbg_declare(ptr %7, !243, !DIExpression(), !245)
  store ptr null, ptr %7, align 8, !dbg !245
  br label %40, !dbg !246

40:                                               ; preds = %43, %39
  %41 = call i32 @bounded_spsc_deq(ptr noundef @g_queue, ptr noundef %7), !dbg !246
  %42 = icmp ne i32 %41, 0, !dbg !246
  br i1 %42, label %43, label %44, !dbg !246

43:                                               ; preds = %40
  br label %40, !dbg !246, !llvm.loop !247

44:                                               ; preds = %40
    #dbg_declare(ptr %8, !249, !DIExpression(), !250)
  %45 = load ptr, ptr %7, align 8, !dbg !251
  store ptr %45, ptr %8, align 8, !dbg !250
  %46 = load ptr, ptr %8, align 8, !dbg !252
  %47 = icmp ne ptr %46, null, !dbg !252
  br i1 %47, label %48, label %67, !dbg !254

48:                                               ; preds = %44
  %49 = load ptr, ptr %8, align 8, !dbg !255
  %50 = getelementptr inbounds %struct.point_s, ptr %49, i32 0, i32 0, !dbg !255
  %51 = load i32, ptr %50, align 4, !dbg !255
  %52 = load ptr, ptr %8, align 8, !dbg !255
  %53 = getelementptr inbounds %struct.point_s, ptr %52, i32 0, i32 1, !dbg !255
  %54 = load i32, ptr %53, align 4, !dbg !255
  %55 = icmp eq i32 %51, %54, !dbg !255
  br i1 %55, label %56, label %57, !dbg !259

56:                                               ; preds = %48
  br label %58, !dbg !259

57:                                               ; preds = %48
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 49, ptr noundef @__PRETTY_FUNCTION__.run) #6, !dbg !255
  unreachable, !dbg !255

58:                                               ; preds = %56
  %59 = load ptr, ptr %8, align 8, !dbg !260
  %60 = getelementptr inbounds %struct.point_s, ptr %59, i32 0, i32 0, !dbg !260
  %61 = load i32, ptr %60, align 4, !dbg !260
  %62 = icmp eq i32 %61, 1, !dbg !260
  br i1 %62, label %63, label %64, !dbg !263

63:                                               ; preds = %58
  br label %65, !dbg !263

64:                                               ; preds = %58
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.run) #6, !dbg !260
  unreachable, !dbg !260

65:                                               ; preds = %63
  %66 = load ptr, ptr %8, align 8, !dbg !264
  call void @free(ptr noundef %66) #7, !dbg !265
  br label %68, !dbg !266

67:                                               ; preds = %44
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.run) #6, !dbg !267
  unreachable, !dbg !267

68:                                               ; preds = %65
  br label %69, !dbg !271

69:                                               ; preds = %68
  %70 = load i32, ptr %6, align 4, !dbg !272
  %71 = add nsw i32 %70, 1, !dbg !272
  store i32 %71, ptr %6, align 4, !dbg !272
  br label %36, !dbg !273, !llvm.loop !274

72:                                               ; preds = %36
  br label %73

73:                                               ; preds = %72, %34
  ret ptr null, !dbg !276
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_spsc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !277 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !282, !DIExpression(), !283)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !284, !DIExpression(), !285)
  %8 = load ptr, ptr %4, align 8, !dbg !286
  %9 = icmp ne ptr %8, null, !dbg !286
  br i1 %9, label %10, label %12, !dbg !286

10:                                               ; preds = %2
  br i1 true, label %11, label %12, !dbg !289

11:                                               ; preds = %10
  br label %13, !dbg !289

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 66, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #6, !dbg !286
  unreachable, !dbg !286

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 8, !dbg !290
  %15 = icmp ne ptr %14, null, !dbg !290
  br i1 %15, label %16, label %18, !dbg !290

16:                                               ; preds = %13
  br i1 true, label %17, label %18, !dbg !293

17:                                               ; preds = %16
  br label %19, !dbg !293

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #6, !dbg !290
  unreachable, !dbg !290

19:                                               ; preds = %17
    #dbg_declare(ptr %6, !294, !DIExpression(), !295)
  %20 = load ptr, ptr %4, align 8, !dbg !296
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 2, !dbg !297
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21), !dbg !298
  store i32 %22, ptr %6, align 4, !dbg !295
    #dbg_declare(ptr %7, !299, !DIExpression(), !300)
  %23 = load ptr, ptr %4, align 8, !dbg !301
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 1, !dbg !302
  %25 = call i32 @vatomic32_read_rlx(ptr noundef %24), !dbg !303
  store i32 %25, ptr %7, align 4, !dbg !300
  %26 = load i32, ptr %6, align 4, !dbg !304
  %27 = load i32, ptr %7, align 4, !dbg !306
  %28 = sub i32 %26, %27, !dbg !307
  %29 = load ptr, ptr %4, align 8, !dbg !308
  %30 = getelementptr inbounds %struct.bounded_spsc_t, ptr %29, i32 0, i32 3, !dbg !309
  %31 = load i32, ptr %30, align 8, !dbg !309
  %32 = icmp eq i32 %28, %31, !dbg !310
  br i1 %32, label %33, label %34, !dbg !311

33:                                               ; preds = %19
  store i32 1, ptr %3, align 4, !dbg !312
  br label %50, !dbg !312

34:                                               ; preds = %19
  %35 = load ptr, ptr %5, align 8, !dbg !314
  %36 = load ptr, ptr %4, align 8, !dbg !315
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 0, !dbg !316
  %38 = load ptr, ptr %37, align 8, !dbg !316
  %39 = load i32, ptr %6, align 4, !dbg !317
  %40 = load ptr, ptr %4, align 8, !dbg !318
  %41 = getelementptr inbounds %struct.bounded_spsc_t, ptr %40, i32 0, i32 3, !dbg !319
  %42 = load i32, ptr %41, align 8, !dbg !319
  %43 = urem i32 %39, %42, !dbg !320
  %44 = zext i32 %43 to i64, !dbg !315
  %45 = getelementptr inbounds ptr, ptr %38, i64 %44, !dbg !315
  store ptr %35, ptr %45, align 8, !dbg !321
  %46 = load ptr, ptr %4, align 8, !dbg !322
  %47 = getelementptr inbounds %struct.bounded_spsc_t, ptr %46, i32 0, i32 2, !dbg !323
  %48 = load i32, ptr %6, align 4, !dbg !324
  %49 = add i32 %48, 1, !dbg !325
  call void @vatomic32_write_rel(ptr noundef %47, i32 noundef %49), !dbg !326
  store i32 0, ptr %3, align 4, !dbg !327
  br label %50, !dbg !327

50:                                               ; preds = %34, %33
  %51 = load i32, ptr %3, align 4, !dbg !328
  ret i32 %51, !dbg !328
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_spsc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !329 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !332, !DIExpression(), !333)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !334, !DIExpression(), !335)
  %8 = load ptr, ptr %4, align 8, !dbg !336
  %9 = icmp ne ptr %8, null, !dbg !336
  br i1 %9, label %10, label %12, !dbg !336

10:                                               ; preds = %2
  br i1 true, label %11, label %12, !dbg !339

11:                                               ; preds = %10
  br label %13, !dbg !339

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 94, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #6, !dbg !336
  unreachable, !dbg !336

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 8, !dbg !340
  %15 = icmp ne ptr %14, null, !dbg !340
  br i1 %15, label %16, label %18, !dbg !340

16:                                               ; preds = %13
  br i1 true, label %17, label %18, !dbg !343

17:                                               ; preds = %16
  br label %19, !dbg !343

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 95, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #6, !dbg !340
  unreachable, !dbg !340

19:                                               ; preds = %17
    #dbg_declare(ptr %6, !344, !DIExpression(), !345)
  %20 = load ptr, ptr %4, align 8, !dbg !346
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 1, !dbg !347
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21), !dbg !348
  store i32 %22, ptr %6, align 4, !dbg !345
    #dbg_declare(ptr %7, !349, !DIExpression(), !350)
  %23 = load ptr, ptr %4, align 8, !dbg !351
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 2, !dbg !352
  %25 = call i32 @vatomic32_read_acq(ptr noundef %24), !dbg !353
  store i32 %25, ptr %7, align 4, !dbg !350
  %26 = load i32, ptr %7, align 4, !dbg !354
  %27 = load i32, ptr %6, align 4, !dbg !356
  %28 = sub i32 %26, %27, !dbg !357
  %29 = icmp eq i32 %28, 0, !dbg !358
  br i1 %29, label %30, label %31, !dbg !359

30:                                               ; preds = %19
  store i32 2, ptr %3, align 4, !dbg !360
  br label %48, !dbg !360

31:                                               ; preds = %19
  %32 = load ptr, ptr %4, align 8, !dbg !362
  %33 = getelementptr inbounds %struct.bounded_spsc_t, ptr %32, i32 0, i32 0, !dbg !363
  %34 = load ptr, ptr %33, align 8, !dbg !363
  %35 = load i32, ptr %6, align 4, !dbg !364
  %36 = load ptr, ptr %4, align 8, !dbg !365
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 3, !dbg !366
  %38 = load i32, ptr %37, align 8, !dbg !366
  %39 = urem i32 %35, %38, !dbg !367
  %40 = zext i32 %39 to i64, !dbg !362
  %41 = getelementptr inbounds ptr, ptr %34, i64 %40, !dbg !362
  %42 = load ptr, ptr %41, align 8, !dbg !362
  %43 = load ptr, ptr %5, align 8, !dbg !368
  store ptr %42, ptr %43, align 8, !dbg !369
  %44 = load ptr, ptr %4, align 8, !dbg !370
  %45 = getelementptr inbounds %struct.bounded_spsc_t, ptr %44, i32 0, i32 1, !dbg !371
  %46 = load i32, ptr %6, align 4, !dbg !372
  %47 = add i32 %46, 1, !dbg !373
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %47), !dbg !374
  store i32 0, ptr %3, align 4, !dbg !375
  br label %48, !dbg !375

48:                                               ; preds = %31, %30
  %49 = load i32, ptr %3, align 4, !dbg !376
  ret i32 %49, !dbg !376
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !377 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  store i32 0, ptr %1, align 4
  call void @bounded_spsc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 2), !dbg !380
    #dbg_declare(ptr %2, !381, !DIExpression(), !383)
  store i64 0, ptr %2, align 8, !dbg !383
  br label %3, !dbg !384

3:                                                ; preds = %16, %0
  %4 = load i64, ptr %2, align 8, !dbg !385
  %5 = icmp ult i64 %4, 3, !dbg !387
  br i1 %5, label %6, label %19, !dbg !388

6:                                                ; preds = %3
  %7 = call noalias ptr @malloc(i64 noundef 8) #8, !dbg !389
  %8 = load i64, ptr %2, align 8, !dbg !391
  %9 = getelementptr inbounds [3 x ptr], ptr @g_points, i64 0, i64 %8, !dbg !392
  store ptr %7, ptr %9, align 8, !dbg !393
  %10 = load i64, ptr %2, align 8, !dbg !394
  %11 = getelementptr inbounds [3 x ptr], ptr @g_points, i64 0, i64 %10, !dbg !396
  %12 = load ptr, ptr %11, align 8, !dbg !396
  %13 = icmp eq ptr %12, null, !dbg !397
  br i1 %13, label %14, label %15, !dbg !398

14:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.main) #6, !dbg !399
  unreachable, !dbg !399

15:                                               ; preds = %6
  br label %16, !dbg !403

16:                                               ; preds = %15
  %17 = load i64, ptr %2, align 8, !dbg !404
  %18 = add i64 %17, 1, !dbg !404
  store i64 %18, ptr %2, align 8, !dbg !404
  br label %3, !dbg !405, !llvm.loop !406

19:                                               ; preds = %3
  call void @launch_threads(i64 noundef 2, ptr noundef @run), !dbg !408
  ret i32 0, !dbg !409
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @bounded_spsc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !410 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !413, !DIExpression(), !414)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !415, !DIExpression(), !416)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !417, !DIExpression(), !418)
  %7 = load ptr, ptr %5, align 8, !dbg !419
  %8 = icmp ne ptr %7, null, !dbg !419
  br i1 %8, label %9, label %11, !dbg !419

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !422

10:                                               ; preds = %9
  br label %12, !dbg !422

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.7, i32 noundef 45, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #6, !dbg !419
  unreachable, !dbg !419

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !423
  %14 = icmp ne i32 %13, 0, !dbg !423
  br i1 %14, label %15, label %17, !dbg !423

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !426

16:                                               ; preds = %15
  br label %18, !dbg !426

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.13, ptr noundef @.str.7, i32 noundef 46, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #6, !dbg !423
  unreachable, !dbg !423

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 8, !dbg !427
  %20 = load ptr, ptr %4, align 8, !dbg !428
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 0, !dbg !429
  store ptr %19, ptr %21, align 8, !dbg !430
  %22 = load i32, ptr %6, align 4, !dbg !431
  %23 = load ptr, ptr %4, align 8, !dbg !432
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 3, !dbg !433
  store i32 %22, ptr %24, align 8, !dbg !434
  %25 = load ptr, ptr %4, align 8, !dbg !435
  %26 = getelementptr inbounds %struct.bounded_spsc_t, ptr %25, i32 0, i32 1, !dbg !436
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !437
  %27 = load ptr, ptr %4, align 8, !dbg !438
  %28 = getelementptr inbounds %struct.bounded_spsc_t, ptr %27, i32 0, i32 2, !dbg !439
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !440
  ret void, !dbg !441
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @launch_threads(i64 noundef %0, ptr noundef %1) #0 !dbg !442 {
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i64 %0, ptr %3, align 8
    #dbg_declare(ptr %3, !445, !DIExpression(), !446)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !447, !DIExpression(), !448)
    #dbg_declare(ptr %5, !449, !DIExpression(), !450)
  %6 = load i64, ptr %3, align 8, !dbg !451
  %7 = mul i64 32, %6, !dbg !452
  %8 = call noalias ptr @malloc(i64 noundef %7) #8, !dbg !453
  store ptr %8, ptr %5, align 8, !dbg !450
  %9 = load ptr, ptr %5, align 8, !dbg !454
  %10 = load i64, ptr %3, align 8, !dbg !455
  %11 = load ptr, ptr %4, align 8, !dbg !456
  call void @create_threads(ptr noundef %9, i64 noundef %10, ptr noundef %11, i1 noundef true), !dbg !457
  %12 = load ptr, ptr %5, align 8, !dbg !458
  %13 = load i64, ptr %3, align 8, !dbg !459
  call void @await_threads(ptr noundef %12, i64 noundef %13), !dbg !460
  %14 = load ptr, ptr %5, align 8, !dbg !461
  call void @free(ptr noundef %14) #7, !dbg !462
  ret void, !dbg !463
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !464 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !470, !DIExpression(), !471)
    #dbg_declare(ptr %3, !472, !DIExpression(), !473)
  %4 = load ptr, ptr %2, align 8, !dbg !474
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !475
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #7, !dbg !476, !srcloc !477
  store i32 %6, ptr %3, align 4, !dbg !476
  %7 = load i32, ptr %3, align 4, !dbg !478
  ret i32 %7, !dbg !479
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !480 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !484, !DIExpression(), !485)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !486, !DIExpression(), !487)
  %5 = load i32, ptr %4, align 4, !dbg !488
  %6 = load ptr, ptr %3, align 8, !dbg !489
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !490
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #7, !dbg !491, !srcloc !492
  ret void, !dbg !493
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !494 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !495, !DIExpression(), !496)
    #dbg_declare(ptr %3, !497, !DIExpression(), !498)
  %4 = load ptr, ptr %2, align 8, !dbg !499
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !500
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #7, !dbg !501, !srcloc !502
  store i32 %6, ptr %3, align 4, !dbg !501
  %7 = load i32, ptr %3, align 4, !dbg !503
  ret i32 %7, !dbg !504
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !505 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !507, !DIExpression(), !508)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !509, !DIExpression(), !510)
  %5 = load ptr, ptr %3, align 8, !dbg !511
  %6 = load i32, ptr %4, align 4, !dbg !512
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !513
  ret void, !dbg !514
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !515 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !516, !DIExpression(), !517)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !518, !DIExpression(), !519)
  %5 = load i32, ptr %4, align 4, !dbg !520
  %6 = load ptr, ptr %3, align 8, !dbg !521
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !522
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #7, !dbg !523, !srcloc !524
  ret void, !dbg !525
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @create_threads(ptr noundef %0, i64 noundef %1, ptr noundef %2, i1 noundef %3) #0 !dbg !526 {
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i8, align 1
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !529, !DIExpression(), !530)
  store i64 %1, ptr %6, align 8
    #dbg_declare(ptr %6, !531, !DIExpression(), !532)
  store ptr %2, ptr %7, align 8
    #dbg_declare(ptr %7, !533, !DIExpression(), !534)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !535, !DIExpression(), !536)
    #dbg_declare(ptr %9, !537, !DIExpression(), !538)
  store i64 0, ptr %9, align 8, !dbg !538
  store i64 0, ptr %9, align 8, !dbg !539
  br label %11, !dbg !541

11:                                               ; preds = %41, %4
  %12 = load i64, ptr %9, align 8, !dbg !542
  %13 = load i64, ptr %6, align 8, !dbg !544
  %14 = icmp ult i64 %12, %13, !dbg !545
  br i1 %14, label %15, label %44, !dbg !546

15:                                               ; preds = %11
  %16 = load i64, ptr %9, align 8, !dbg !547
  %17 = load ptr, ptr %5, align 8, !dbg !549
  %18 = load i64, ptr %9, align 8, !dbg !550
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i64 %18, !dbg !549
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !551
  store i64 %16, ptr %20, align 8, !dbg !552
  %21 = load ptr, ptr %7, align 8, !dbg !553
  %22 = load ptr, ptr %5, align 8, !dbg !554
  %23 = load i64, ptr %9, align 8, !dbg !555
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i64 %23, !dbg !554
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !556
  store ptr %21, ptr %25, align 8, !dbg !557
  %26 = load i8, ptr %8, align 1, !dbg !558
  %27 = trunc i8 %26 to i1, !dbg !558
  %28 = load ptr, ptr %5, align 8, !dbg !559
  %29 = load i64, ptr %9, align 8, !dbg !560
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i64 %29, !dbg !559
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !561
  %32 = zext i1 %27 to i8, !dbg !562
  store i8 %32, ptr %31, align 8, !dbg !562
  %33 = load ptr, ptr %5, align 8, !dbg !563
  %34 = load i64, ptr %9, align 8, !dbg !564
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i64 %34, !dbg !563
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !565
  %37 = load ptr, ptr %5, align 8, !dbg !566
  %38 = load i64, ptr %9, align 8, !dbg !567
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i64 %38, !dbg !566
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #7, !dbg !568
  br label %41, !dbg !569

41:                                               ; preds = %15
  %42 = load i64, ptr %9, align 8, !dbg !570
  %43 = add i64 %42, 1, !dbg !570
  store i64 %43, ptr %9, align 8, !dbg !570
  br label %11, !dbg !571, !llvm.loop !572

44:                                               ; preds = %11
  call void @vatomic32_write(ptr noundef @g_go, i32 noundef 1), !dbg !574
  ret void, !dbg !575
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @await_threads(ptr noundef %0, i64 noundef %1) #0 !dbg !576 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !579, !DIExpression(), !580)
  store i64 %1, ptr %4, align 8
    #dbg_declare(ptr %4, !581, !DIExpression(), !582)
    #dbg_declare(ptr %5, !583, !DIExpression(), !584)
  store i64 0, ptr %5, align 8, !dbg !584
  store i64 0, ptr %5, align 8, !dbg !585
  br label %6, !dbg !587

6:                                                ; preds = %17, %2
  %7 = load i64, ptr %5, align 8, !dbg !588
  %8 = load i64, ptr %4, align 8, !dbg !590
  %9 = icmp ult i64 %7, %8, !dbg !591
  br i1 %9, label %10, label %20, !dbg !592

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 8, !dbg !593
  %12 = load i64, ptr %5, align 8, !dbg !595
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i64 %12, !dbg !593
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !596
  %15 = load i64, ptr %14, align 8, !dbg !596
  %16 = call i32 @pthread_join(i64 noundef %15, ptr noundef null), !dbg !597
  br label %17, !dbg !598

17:                                               ; preds = %10
  %18 = load i64, ptr %5, align 8, !dbg !599
  %19 = add i64 %18, 1, !dbg !599
  store i64 %19, ptr %5, align 8, !dbg !599
  br label %6, !dbg !600, !llvm.loop !601

20:                                               ; preds = %6
  ret void, !dbg !603
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @common_run(ptr noundef %0) #0 !dbg !604 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !605, !DIExpression(), !606)
    #dbg_declare(ptr %3, !607, !DIExpression(), !608)
  %4 = load ptr, ptr %2, align 8, !dbg !609
  store ptr %4, ptr %3, align 8, !dbg !608
  %5 = load ptr, ptr %3, align 8, !dbg !610
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !612
  %7 = load i8, ptr %6, align 8, !dbg !612
  %8 = trunc i8 %7 to i1, !dbg !612
  br i1 %8, label %9, label %13, !dbg !613

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8, !dbg !614
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !615
  %12 = load i64, ptr %11, align 8, !dbg !615
  call void @set_cpu_affinity(i64 noundef %12), !dbg !616
  br label %13, !dbg !616

13:                                               ; preds = %9, %1
  br label %14, !dbg !617

14:                                               ; preds = %17, %13
  %15 = call i32 @vatomic32_read(ptr noundef @g_go), !dbg !617
  %16 = icmp eq i32 %15, 0, !dbg !617
  br i1 %16, label %17, label %18, !dbg !617

17:                                               ; preds = %14
  br label %14, !dbg !617, !llvm.loop !618

18:                                               ; preds = %14
  %19 = load ptr, ptr %3, align 8, !dbg !620
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 3, !dbg !621
  %21 = load ptr, ptr %20, align 8, !dbg !621
  %22 = load ptr, ptr %3, align 8, !dbg !622
  %23 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 0, i32 1, !dbg !623
  %24 = load i64, ptr %23, align 8, !dbg !623
  %25 = inttoptr i64 %24 to ptr, !dbg !624
  %26 = call ptr %21(ptr noundef %25), !dbg !620
  ret ptr %26, !dbg !625
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @set_cpu_affinity(i64 noundef %0) #0 !dbg !626 {
  %2 = alloca i64, align 8
  %3 = alloca i32, align 4
  %4 = alloca %struct.cpu_set_t, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
    #dbg_declare(ptr %2, !629, !DIExpression(), !630)
    #dbg_declare(ptr %3, !631, !DIExpression(), !632)
  %8 = call i32 @get_nprocs() #7, !dbg !633
  store i32 %8, ptr %3, align 4, !dbg !632
    #dbg_declare(ptr %4, !634, !DIExpression(), !642)
  br label %9, !dbg !643

9:                                                ; preds = %1
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 128, i1 false), !dbg !643
  br label %10, !dbg !643

10:                                               ; preds = %9
    #dbg_declare(ptr %5, !644, !DIExpression(), !645)
  %11 = load i64, ptr %2, align 8, !dbg !646
  %12 = load i32, ptr %3, align 4, !dbg !647
  %13 = zext i32 %12 to i64, !dbg !648
  %14 = urem i64 %11, %13, !dbg !649
  store i64 %14, ptr %5, align 8, !dbg !645
    #dbg_declare(ptr %6, !650, !DIExpression(), !652)
  %15 = load i64, ptr %5, align 8, !dbg !652
  store i64 %15, ptr %6, align 8, !dbg !652
  %16 = load i64, ptr %6, align 8, !dbg !652
  %17 = udiv i64 %16, 8, !dbg !652
  %18 = icmp ult i64 %17, 128, !dbg !652
  br i1 %18, label %19, label %30, !dbg !652

19:                                               ; preds = %10
  %20 = load i64, ptr %6, align 8, !dbg !652
  %21 = urem i64 %20, 64, !dbg !652
  %22 = shl i64 1, %21, !dbg !652
  %23 = getelementptr inbounds %struct.cpu_set_t, ptr %4, i32 0, i32 0, !dbg !652
  %24 = getelementptr inbounds [16 x i64], ptr %23, i64 0, i64 0, !dbg !652
  %25 = load i64, ptr %6, align 8, !dbg !652
  %26 = udiv i64 %25, 64, !dbg !652
  %27 = getelementptr inbounds i64, ptr %24, i64 %26, !dbg !652
  %28 = load i64, ptr %27, align 8, !dbg !652
  %29 = or i64 %28, %22, !dbg !652
  store i64 %29, ptr %27, align 8, !dbg !652
  br label %31, !dbg !652

30:                                               ; preds = %10
  br label %31, !dbg !652

31:                                               ; preds = %30, %19
  %32 = phi i64 [ %29, %19 ], [ 0, %30 ], !dbg !652
  store i64 %32, ptr %7, align 8, !dbg !652
  %33 = load i64, ptr %7, align 8, !dbg !652
  %34 = call i32 @sched_setaffinity(i32 noundef 0, i64 noundef 128, ptr noundef %4) #7, !dbg !653
  %35 = icmp slt i32 %34, 0, !dbg !655
  br i1 %35, label %36, label %37, !dbg !656

36:                                               ; preds = %31
  call void @__assert_fail(ptr noundef @.str.14, ptr noundef @.str.15, i32 noundef 83, ptr noundef @__PRETTY_FUNCTION__.set_cpu_affinity) #6, !dbg !657
  unreachable, !dbg !657

37:                                               ; preds = %31
  ret void, !dbg !661
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read(ptr noundef %0) #0 !dbg !662 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !663, !DIExpression(), !664)
    #dbg_declare(ptr %3, !665, !DIExpression(), !666)
  %4 = load ptr, ptr %2, align 8, !dbg !667
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !668
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #7, !dbg !669, !srcloc !670
  store i32 %6, ptr %3, align 4, !dbg !669
  %7 = load i32, ptr %3, align 4, !dbg !671
  ret i32 %7, !dbg !672
}

; Function Attrs: nounwind
declare i32 @get_nprocs() #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: nounwind
declare i32 @sched_setaffinity(i32 noundef, i64 noundef, ptr noundef) #2

declare i32 @pthread_join(i64 noundef, ptr noundef) #5

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { cold noreturn nounwind }
attributes #7 = { nounwind }
attributes #8 = { nounwind allocsize(0) }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!183, !184, !185, !186, !187, !188, !189}
!llvm.ident = !{!190}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_points", scope: !2, file: !25, line: 27, type: !180, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !55, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_spsc.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "831d4cb2cebb032ec9c6165e5dff19fb")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !19, !22, !23, !35, !29, !52, !54}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 51, baseType: !16)
!15 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !17, line: 18, baseType: !18)
!17 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!18 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 45, baseType: !20)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !21, line: 79, baseType: !18)
!21 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "point_t", file: !25, line: 21, baseType: !26)
!25 = !DIFile(filename: "libvsync/test/queue/bounded_spsc.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "831d4cb2cebb032ec9c6165e5dff19fb")
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "point_s", file: !25, line: 18, size: 64, elements: !27)
!27 = !{!28, !34}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !26, file: !25, line: 19, baseType: !29, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 43, baseType: !30)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !31, line: 26, baseType: !32)
!31 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !33, line: 42, baseType: !7)
!33 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!34 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !26, file: !25, line: 20, baseType: !29, size: 32, offset: 32)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !37, line: 46, baseType: !38)
!37 = !DIFile(filename: "libvsync/test/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c0e764b4717a6c250de9f7099604c45")
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !37, line: 41, size: 256, elements: !39)
!39 = !{!40, !43, !44, !47}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !38, file: !37, line: 42, baseType: !41, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !42, line: 27, baseType: !18)
!42 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!43 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !38, file: !37, line: 43, baseType: !14, size: 64, offset: 64)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !38, file: !37, line: 44, baseType: !45, size: 8, offset: 128)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !15, line: 52, baseType: !46)
!46 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !38, file: !37, line: 45, baseType: !48, size: 64, offset: 192)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !37, line: 39, baseType: !49)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!50 = !DISubroutineType(types: !51)
!51 = !{!22, !22}
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "__cpu_mask", file: !53, line: 32, baseType: !18)
!53 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/cpu-set.h", directory: "", checksumkind: CSK_MD5, checksum: "17a7545349332700080c44ecb63c5e96")
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!55 = !{!56, !62, !67, !73, !78, !80, !85, !90, !95, !111, !0, !113, !118, !123, !128, !133, !135, !137, !142, !145, !150, !155, !160, !165, !170, !175, !178}
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !25, line: 49, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 168, elements: !60)
!59 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!60 = !{!61}
!61 = !DISubrange(count: 21)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !25, line: 49, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 320, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 40)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !25, line: 49, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 144, elements: !71)
!70 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !59)
!71 = !{!72}
!72 = !DISubrange(count: 18)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !25, line: 50, type: !75, isLocal: true, isDefinition: true)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 112, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 14)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(scope: null, file: !25, line: 53, type: !58, isLocal: true, isDefinition: true)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !25, line: 67, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 200, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 25)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !25, line: 67, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 120, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 15)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !25, line: 23, type: !92, isLocal: false, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 2)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !25, line: 24, type: !97, isLocal: false, isDefinition: true)
!97 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_spsc_t", file: !98, line: 33, baseType: !99)
!98 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_spsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ce625971481aa0d986d34d2410499161")
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !98, line: 28, size: 192, elements: !100)
!100 = !{!101, !103, !109, !110}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !99, file: !98, line: 29, baseType: !102, size: 64)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !99, file: !98, line: 30, baseType: !104, size: 32, align: 32, offset: 64)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !105, line: 35, baseType: !106)
!105 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !105, line: 33, size: 32, align: 32, elements: !107)
!107 = !{!108}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !106, file: !105, line: 34, baseType: !29, size: 32)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !99, file: !98, line: 31, baseType: !104, size: 32, align: 32, offset: 96)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !99, file: !98, line: 32, baseType: !29, size: 32, offset: 128)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !25, line: 25, type: !104, isLocal: false, isDefinition: true)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !98, line: 66, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 80, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 10)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !98, line: 66, type: !120, isLocal: true, isDefinition: true)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 136, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 17)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !98, line: 66, type: !125, isLocal: true, isDefinition: true)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 392, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 49)
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(scope: null, file: !98, line: 66, type: !130, isLocal: true, isDefinition: true)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 456, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 57)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !98, line: 67, type: !115, isLocal: true, isDefinition: true)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(scope: null, file: !98, line: 67, type: !120, isLocal: true, isDefinition: true)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !98, line: 94, type: !139, isLocal: true, isDefinition: true)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 464, elements: !140)
!140 = !{!141}
!141 = !DISubrange(count: 58)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !98, line: 45, type: !144, isLocal: true, isDefinition: true)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 120, elements: !88)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !98, line: 45, type: !147, isLocal: true, isDefinition: true)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 176, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 22)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !98, line: 45, type: !152, isLocal: true, isDefinition: true)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 488, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 61)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !98, line: 46, type: !157, isLocal: true, isDefinition: true)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 152, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 19)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(scope: null, file: !98, line: 46, type: !162, isLocal: true, isDefinition: true)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 248, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 31)
!165 = !DIGlobalVariableExpression(var: !166, expr: !DIExpression())
!166 = distinct !DIGlobalVariable(scope: null, file: !37, line: 83, type: !167, isLocal: true, isDefinition: true)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 240, elements: !168)
!168 = !{!169}
!169 = !DISubrange(count: 30)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !37, line: 83, type: !172, isLocal: true, isDefinition: true)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 400, elements: !173)
!173 = !{!174}
!174 = !DISubrange(count: 50)
!175 = !DIGlobalVariableExpression(var: !176, expr: !DIExpression())
!176 = distinct !DIGlobalVariable(scope: null, file: !37, line: 83, type: !177, isLocal: true, isDefinition: true)
!177 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 248, elements: !163)
!178 = !DIGlobalVariableExpression(var: !179, expr: !DIExpression())
!179 = distinct !DIGlobalVariable(name: "g_go", scope: !2, file: !37, line: 33, type: !104, isLocal: true, isDefinition: true)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 192, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 3)
!183 = !{i32 7, !"Dwarf Version", i32 5}
!184 = !{i32 2, !"Debug Info Version", i32 3}
!185 = !{i32 1, !"wchar_size", i32 4}
!186 = !{i32 8, !"PIC Level", i32 2}
!187 = !{i32 7, !"PIE Level", i32 2}
!188 = !{i32 7, !"uwtable", i32 2}
!189 = !{i32 7, !"frame-pointer", i32 1}
!190 = !{!"Debian clang version 19.1.7 (3+b1)"}
!191 = distinct !DISubprogram(name: "run", scope: !25, file: !25, line: 30, type: !50, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !192)
!192 = !{}
!193 = !DILocalVariable(name: "arg", arg: 1, scope: !191, file: !25, line: 30, type: !22)
!194 = !DILocation(line: 30, column: 11, scope: !191)
!195 = !DILocalVariable(name: "tid", scope: !191, file: !25, line: 32, type: !14)
!196 = !DILocation(line: 32, column: 13, scope: !191)
!197 = !DILocation(line: 32, column: 40, scope: !191)
!198 = !DILocation(line: 32, column: 28, scope: !191)
!199 = !DILocation(line: 34, column: 9, scope: !200)
!200 = distinct !DILexicalBlock(scope: !191, file: !25, line: 34, column: 9)
!201 = !DILocation(line: 34, column: 13, scope: !200)
!202 = !DILocation(line: 34, column: 9, scope: !191)
!203 = !DILocalVariable(name: "i", scope: !204, file: !25, line: 35, type: !14)
!204 = distinct !DILexicalBlock(scope: !205, file: !25, line: 35, column: 9)
!205 = distinct !DILexicalBlock(scope: !200, file: !25, line: 34, column: 19)
!206 = !DILocation(line: 35, column: 22, scope: !204)
!207 = !DILocation(line: 35, column: 14, scope: !204)
!208 = !DILocation(line: 35, column: 29, scope: !209)
!209 = distinct !DILexicalBlock(scope: !204, file: !25, line: 35, column: 9)
!210 = !DILocation(line: 35, column: 31, scope: !209)
!211 = !DILocation(line: 35, column: 9, scope: !204)
!212 = !DILocalVariable(name: "point", scope: !213, file: !25, line: 36, type: !23)
!213 = distinct !DILexicalBlock(scope: !209, file: !25, line: 35, column: 46)
!214 = !DILocation(line: 36, column: 22, scope: !213)
!215 = !DILocation(line: 36, column: 39, scope: !213)
!216 = !DILocation(line: 36, column: 30, scope: !213)
!217 = !DILocation(line: 37, column: 13, scope: !213)
!218 = !DILocation(line: 37, column: 20, scope: !213)
!219 = !DILocation(line: 37, column: 28, scope: !213)
!220 = !DILocation(line: 38, column: 13, scope: !213)
!221 = !DILocation(line: 38, column: 20, scope: !213)
!222 = !DILocation(line: 38, column: 28, scope: !213)
!223 = !DILocation(line: 39, column: 13, scope: !213)
!224 = distinct !{!224, !223, !225, !226}
!225 = !DILocation(line: 40, column: 17, scope: !213)
!226 = !{!"llvm.loop.mustprogress"}
!227 = !DILocation(line: 41, column: 9, scope: !213)
!228 = !DILocation(line: 35, column: 42, scope: !209)
!229 = !DILocation(line: 35, column: 9, scope: !209)
!230 = distinct !{!230, !211, !231, !226}
!231 = !DILocation(line: 41, column: 9, scope: !204)
!232 = !DILocation(line: 42, column: 5, scope: !205)
!233 = !DILocalVariable(name: "i", scope: !234, file: !25, line: 43, type: !236)
!234 = distinct !DILexicalBlock(scope: !235, file: !25, line: 43, column: 9)
!235 = distinct !DILexicalBlock(scope: !200, file: !25, line: 42, column: 12)
!236 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!237 = !DILocation(line: 43, column: 18, scope: !234)
!238 = !DILocation(line: 43, column: 14, scope: !234)
!239 = !DILocation(line: 43, column: 25, scope: !240)
!240 = distinct !DILexicalBlock(scope: !234, file: !25, line: 43, column: 9)
!241 = !DILocation(line: 43, column: 27, scope: !240)
!242 = !DILocation(line: 43, column: 9, scope: !234)
!243 = !DILocalVariable(name: "r", scope: !244, file: !25, line: 44, type: !22)
!244 = distinct !DILexicalBlock(scope: !240, file: !25, line: 43, column: 42)
!245 = !DILocation(line: 44, column: 19, scope: !244)
!246 = !DILocation(line: 45, column: 13, scope: !244)
!247 = distinct !{!247, !246, !248, !226}
!248 = !DILocation(line: 46, column: 17, scope: !244)
!249 = !DILocalVariable(name: "point", scope: !244, file: !25, line: 47, type: !23)
!250 = !DILocation(line: 47, column: 22, scope: !244)
!251 = !DILocation(line: 47, column: 41, scope: !244)
!252 = !DILocation(line: 48, column: 17, scope: !253)
!253 = distinct !DILexicalBlock(scope: !244, file: !25, line: 48, column: 17)
!254 = !DILocation(line: 48, column: 17, scope: !244)
!255 = !DILocation(line: 49, column: 17, scope: !256)
!256 = distinct !DILexicalBlock(scope: !257, file: !25, line: 49, column: 17)
!257 = distinct !DILexicalBlock(scope: !258, file: !25, line: 49, column: 17)
!258 = distinct !DILexicalBlock(scope: !253, file: !25, line: 48, column: 24)
!259 = !DILocation(line: 49, column: 17, scope: !257)
!260 = !DILocation(line: 50, column: 17, scope: !261)
!261 = distinct !DILexicalBlock(scope: !262, file: !25, line: 50, column: 17)
!262 = distinct !DILexicalBlock(scope: !258, file: !25, line: 50, column: 17)
!263 = !DILocation(line: 50, column: 17, scope: !262)
!264 = !DILocation(line: 51, column: 22, scope: !258)
!265 = !DILocation(line: 51, column: 17, scope: !258)
!266 = !DILocation(line: 52, column: 13, scope: !258)
!267 = !DILocation(line: 53, column: 17, scope: !268)
!268 = distinct !DILexicalBlock(scope: !269, file: !25, line: 53, column: 17)
!269 = distinct !DILexicalBlock(scope: !270, file: !25, line: 53, column: 17)
!270 = distinct !DILexicalBlock(scope: !253, file: !25, line: 52, column: 20)
!271 = !DILocation(line: 55, column: 9, scope: !244)
!272 = !DILocation(line: 43, column: 38, scope: !240)
!273 = !DILocation(line: 43, column: 9, scope: !240)
!274 = distinct !{!274, !242, !275, !226}
!275 = !DILocation(line: 55, column: 9, scope: !234)
!276 = !DILocation(line: 57, column: 5, scope: !191)
!277 = distinct !DISubprogram(name: "bounded_spsc_enq", scope: !98, file: !98, line: 64, type: !278, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!278 = !DISubroutineType(types: !279)
!279 = !{!280, !281, !22}
!280 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 64)
!282 = !DILocalVariable(name: "q", arg: 1, scope: !277, file: !98, line: 64, type: !281)
!283 = !DILocation(line: 64, column: 34, scope: !277)
!284 = !DILocalVariable(name: "v", arg: 2, scope: !277, file: !98, line: 64, type: !22)
!285 = !DILocation(line: 64, column: 43, scope: !277)
!286 = !DILocation(line: 66, column: 5, scope: !287)
!287 = distinct !DILexicalBlock(scope: !288, file: !98, line: 66, column: 5)
!288 = distinct !DILexicalBlock(scope: !277, file: !98, line: 66, column: 5)
!289 = !DILocation(line: 66, column: 5, scope: !288)
!290 = !DILocation(line: 67, column: 5, scope: !291)
!291 = distinct !DILexicalBlock(scope: !292, file: !98, line: 67, column: 5)
!292 = distinct !DILexicalBlock(scope: !277, file: !98, line: 67, column: 5)
!293 = !DILocation(line: 67, column: 5, scope: !292)
!294 = !DILocalVariable(name: "tail", scope: !277, file: !98, line: 69, type: !29)
!295 = !DILocation(line: 69, column: 15, scope: !277)
!296 = !DILocation(line: 69, column: 42, scope: !277)
!297 = !DILocation(line: 69, column: 45, scope: !277)
!298 = !DILocation(line: 69, column: 22, scope: !277)
!299 = !DILocalVariable(name: "head", scope: !277, file: !98, line: 70, type: !29)
!300 = !DILocation(line: 70, column: 15, scope: !277)
!301 = !DILocation(line: 70, column: 42, scope: !277)
!302 = !DILocation(line: 70, column: 45, scope: !277)
!303 = !DILocation(line: 70, column: 22, scope: !277)
!304 = !DILocation(line: 72, column: 9, scope: !305)
!305 = distinct !DILexicalBlock(scope: !277, file: !98, line: 72, column: 9)
!306 = !DILocation(line: 72, column: 16, scope: !305)
!307 = !DILocation(line: 72, column: 14, scope: !305)
!308 = !DILocation(line: 72, column: 24, scope: !305)
!309 = !DILocation(line: 72, column: 27, scope: !305)
!310 = !DILocation(line: 72, column: 21, scope: !305)
!311 = !DILocation(line: 72, column: 9, scope: !277)
!312 = !DILocation(line: 73, column: 9, scope: !313)
!313 = distinct !DILexicalBlock(scope: !305, file: !98, line: 72, column: 33)
!314 = !DILocation(line: 76, column: 30, scope: !277)
!315 = !DILocation(line: 76, column: 5, scope: !277)
!316 = !DILocation(line: 76, column: 8, scope: !277)
!317 = !DILocation(line: 76, column: 12, scope: !277)
!318 = !DILocation(line: 76, column: 19, scope: !277)
!319 = !DILocation(line: 76, column: 22, scope: !277)
!320 = !DILocation(line: 76, column: 17, scope: !277)
!321 = !DILocation(line: 76, column: 28, scope: !277)
!322 = !DILocation(line: 77, column: 26, scope: !277)
!323 = !DILocation(line: 77, column: 29, scope: !277)
!324 = !DILocation(line: 77, column: 35, scope: !277)
!325 = !DILocation(line: 77, column: 40, scope: !277)
!326 = !DILocation(line: 77, column: 5, scope: !277)
!327 = !DILocation(line: 79, column: 5, scope: !277)
!328 = !DILocation(line: 80, column: 1, scope: !277)
!329 = distinct !DISubprogram(name: "bounded_spsc_deq", scope: !98, file: !98, line: 92, type: !330, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!330 = !DISubroutineType(types: !331)
!331 = !{!280, !281, !102}
!332 = !DILocalVariable(name: "q", arg: 1, scope: !329, file: !98, line: 92, type: !281)
!333 = !DILocation(line: 92, column: 34, scope: !329)
!334 = !DILocalVariable(name: "v", arg: 2, scope: !329, file: !98, line: 92, type: !102)
!335 = !DILocation(line: 92, column: 44, scope: !329)
!336 = !DILocation(line: 94, column: 5, scope: !337)
!337 = distinct !DILexicalBlock(scope: !338, file: !98, line: 94, column: 5)
!338 = distinct !DILexicalBlock(scope: !329, file: !98, line: 94, column: 5)
!339 = !DILocation(line: 94, column: 5, scope: !338)
!340 = !DILocation(line: 95, column: 5, scope: !341)
!341 = distinct !DILexicalBlock(scope: !342, file: !98, line: 95, column: 5)
!342 = distinct !DILexicalBlock(scope: !329, file: !98, line: 95, column: 5)
!343 = !DILocation(line: 95, column: 5, scope: !342)
!344 = !DILocalVariable(name: "head", scope: !329, file: !98, line: 97, type: !29)
!345 = !DILocation(line: 97, column: 15, scope: !329)
!346 = !DILocation(line: 97, column: 42, scope: !329)
!347 = !DILocation(line: 97, column: 45, scope: !329)
!348 = !DILocation(line: 97, column: 22, scope: !329)
!349 = !DILocalVariable(name: "tail", scope: !329, file: !98, line: 98, type: !29)
!350 = !DILocation(line: 98, column: 15, scope: !329)
!351 = !DILocation(line: 98, column: 42, scope: !329)
!352 = !DILocation(line: 98, column: 45, scope: !329)
!353 = !DILocation(line: 98, column: 22, scope: !329)
!354 = !DILocation(line: 100, column: 9, scope: !355)
!355 = distinct !DILexicalBlock(scope: !329, file: !98, line: 100, column: 9)
!356 = !DILocation(line: 100, column: 16, scope: !355)
!357 = !DILocation(line: 100, column: 14, scope: !355)
!358 = !DILocation(line: 100, column: 21, scope: !355)
!359 = !DILocation(line: 100, column: 9, scope: !329)
!360 = !DILocation(line: 101, column: 9, scope: !361)
!361 = distinct !DILexicalBlock(scope: !355, file: !98, line: 100, column: 27)
!362 = !DILocation(line: 104, column: 10, scope: !329)
!363 = !DILocation(line: 104, column: 13, scope: !329)
!364 = !DILocation(line: 104, column: 17, scope: !329)
!365 = !DILocation(line: 104, column: 24, scope: !329)
!366 = !DILocation(line: 104, column: 27, scope: !329)
!367 = !DILocation(line: 104, column: 22, scope: !329)
!368 = !DILocation(line: 104, column: 6, scope: !329)
!369 = !DILocation(line: 104, column: 8, scope: !329)
!370 = !DILocation(line: 105, column: 26, scope: !329)
!371 = !DILocation(line: 105, column: 29, scope: !329)
!372 = !DILocation(line: 105, column: 35, scope: !329)
!373 = !DILocation(line: 105, column: 40, scope: !329)
!374 = !DILocation(line: 105, column: 5, scope: !329)
!375 = !DILocation(line: 107, column: 5, scope: !329)
!376 = !DILocation(line: 108, column: 1, scope: !329)
!377 = distinct !DISubprogram(name: "main", scope: !25, file: !25, line: 61, type: !378, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !192)
!378 = !DISubroutineType(types: !379)
!379 = !{!236}
!380 = !DILocation(line: 63, column: 5, scope: !377)
!381 = !DILocalVariable(name: "i", scope: !382, file: !25, line: 64, type: !14)
!382 = distinct !DILexicalBlock(scope: !377, file: !25, line: 64, column: 5)
!383 = !DILocation(line: 64, column: 18, scope: !382)
!384 = !DILocation(line: 64, column: 10, scope: !382)
!385 = !DILocation(line: 64, column: 25, scope: !386)
!386 = distinct !DILexicalBlock(scope: !382, file: !25, line: 64, column: 5)
!387 = !DILocation(line: 64, column: 27, scope: !386)
!388 = !DILocation(line: 64, column: 5, scope: !382)
!389 = !DILocation(line: 65, column: 23, scope: !390)
!390 = distinct !DILexicalBlock(scope: !386, file: !25, line: 64, column: 42)
!391 = !DILocation(line: 65, column: 18, scope: !390)
!392 = !DILocation(line: 65, column: 9, scope: !390)
!393 = !DILocation(line: 65, column: 21, scope: !390)
!394 = !DILocation(line: 66, column: 22, scope: !395)
!395 = distinct !DILexicalBlock(scope: !390, file: !25, line: 66, column: 13)
!396 = !DILocation(line: 66, column: 13, scope: !395)
!397 = !DILocation(line: 66, column: 25, scope: !395)
!398 = !DILocation(line: 66, column: 13, scope: !390)
!399 = !DILocation(line: 67, column: 13, scope: !400)
!400 = distinct !DILexicalBlock(scope: !401, file: !25, line: 67, column: 13)
!401 = distinct !DILexicalBlock(scope: !402, file: !25, line: 67, column: 13)
!402 = distinct !DILexicalBlock(scope: !395, file: !25, line: 66, column: 34)
!403 = !DILocation(line: 69, column: 5, scope: !390)
!404 = !DILocation(line: 64, column: 38, scope: !386)
!405 = !DILocation(line: 64, column: 5, scope: !386)
!406 = distinct !{!406, !388, !407, !226}
!407 = !DILocation(line: 69, column: 5, scope: !382)
!408 = !DILocation(line: 70, column: 5, scope: !377)
!409 = !DILocation(line: 71, column: 5, scope: !377)
!410 = distinct !DISubprogram(name: "bounded_spsc_init", scope: !98, file: !98, line: 43, type: !411, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!411 = !DISubroutineType(types: !412)
!412 = !{null, !281, !102, !29}
!413 = !DILocalVariable(name: "q", arg: 1, scope: !410, file: !98, line: 43, type: !281)
!414 = !DILocation(line: 43, column: 35, scope: !410)
!415 = !DILocalVariable(name: "b", arg: 2, scope: !410, file: !98, line: 43, type: !102)
!416 = !DILocation(line: 43, column: 45, scope: !410)
!417 = !DILocalVariable(name: "s", arg: 3, scope: !410, file: !98, line: 43, type: !29)
!418 = !DILocation(line: 43, column: 58, scope: !410)
!419 = !DILocation(line: 45, column: 5, scope: !420)
!420 = distinct !DILexicalBlock(scope: !421, file: !98, line: 45, column: 5)
!421 = distinct !DILexicalBlock(scope: !410, file: !98, line: 45, column: 5)
!422 = !DILocation(line: 45, column: 5, scope: !421)
!423 = !DILocation(line: 46, column: 5, scope: !424)
!424 = distinct !DILexicalBlock(scope: !425, file: !98, line: 46, column: 5)
!425 = distinct !DILexicalBlock(scope: !410, file: !98, line: 46, column: 5)
!426 = !DILocation(line: 46, column: 5, scope: !425)
!427 = !DILocation(line: 48, column: 15, scope: !410)
!428 = !DILocation(line: 48, column: 5, scope: !410)
!429 = !DILocation(line: 48, column: 8, scope: !410)
!430 = !DILocation(line: 48, column: 13, scope: !410)
!431 = !DILocation(line: 49, column: 15, scope: !410)
!432 = !DILocation(line: 49, column: 5, scope: !410)
!433 = !DILocation(line: 49, column: 8, scope: !410)
!434 = !DILocation(line: 49, column: 13, scope: !410)
!435 = !DILocation(line: 51, column: 21, scope: !410)
!436 = !DILocation(line: 51, column: 24, scope: !410)
!437 = !DILocation(line: 51, column: 5, scope: !410)
!438 = !DILocation(line: 52, column: 21, scope: !410)
!439 = !DILocation(line: 52, column: 24, scope: !410)
!440 = !DILocation(line: 52, column: 5, scope: !410)
!441 = !DILocation(line: 53, column: 1, scope: !410)
!442 = distinct !DISubprogram(name: "launch_threads", scope: !37, file: !37, line: 119, type: !443, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!443 = !DISubroutineType(types: !444)
!444 = !{null, !14, !48}
!445 = !DILocalVariable(name: "thread_count", arg: 1, scope: !442, file: !37, line: 119, type: !14)
!446 = !DILocation(line: 119, column: 24, scope: !442)
!447 = !DILocalVariable(name: "fun", arg: 2, scope: !442, file: !37, line: 119, type: !48)
!448 = !DILocation(line: 119, column: 51, scope: !442)
!449 = !DILocalVariable(name: "threads", scope: !442, file: !37, line: 121, type: !35)
!450 = !DILocation(line: 121, column: 17, scope: !442)
!451 = !DILocation(line: 121, column: 55, scope: !442)
!452 = !DILocation(line: 121, column: 53, scope: !442)
!453 = !DILocation(line: 121, column: 27, scope: !442)
!454 = !DILocation(line: 123, column: 20, scope: !442)
!455 = !DILocation(line: 123, column: 29, scope: !442)
!456 = !DILocation(line: 123, column: 43, scope: !442)
!457 = !DILocation(line: 123, column: 5, scope: !442)
!458 = !DILocation(line: 125, column: 19, scope: !442)
!459 = !DILocation(line: 125, column: 28, scope: !442)
!460 = !DILocation(line: 125, column: 5, scope: !442)
!461 = !DILocation(line: 127, column: 10, scope: !442)
!462 = !DILocation(line: 127, column: 5, scope: !442)
!463 = !DILocation(line: 128, column: 1, scope: !442)
!464 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !465, file: !465, line: 102, type: !466, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!465 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!466 = !DISubroutineType(types: !467)
!467 = !{!29, !468}
!468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !469, size: 64)
!469 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !104)
!470 = !DILocalVariable(name: "a", arg: 1, scope: !464, file: !465, line: 102, type: !468)
!471 = !DILocation(line: 102, column: 39, scope: !464)
!472 = !DILocalVariable(name: "val", scope: !464, file: !465, line: 104, type: !29)
!473 = !DILocation(line: 104, column: 15, scope: !464)
!474 = !DILocation(line: 107, column: 32, scope: !464)
!475 = !DILocation(line: 107, column: 35, scope: !464)
!476 = !DILocation(line: 105, column: 5, scope: !464)
!477 = !{i64 757237}
!478 = !DILocation(line: 109, column: 12, scope: !464)
!479 = !DILocation(line: 109, column: 5, scope: !464)
!480 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !465, file: !465, line: 228, type: !481, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!481 = !DISubroutineType(types: !482)
!482 = !{null, !483, !29}
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!484 = !DILocalVariable(name: "a", arg: 1, scope: !480, file: !465, line: 228, type: !483)
!485 = !DILocation(line: 228, column: 34, scope: !480)
!486 = !DILocalVariable(name: "v", arg: 2, scope: !480, file: !465, line: 228, type: !29)
!487 = !DILocation(line: 228, column: 47, scope: !480)
!488 = !DILocation(line: 232, column: 32, scope: !480)
!489 = !DILocation(line: 232, column: 44, scope: !480)
!490 = !DILocation(line: 232, column: 47, scope: !480)
!491 = !DILocation(line: 230, column: 5, scope: !480)
!492 = !{i64 761151}
!493 = !DILocation(line: 234, column: 1, scope: !480)
!494 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !465, file: !465, line: 86, type: !466, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!495 = !DILocalVariable(name: "a", arg: 1, scope: !494, file: !465, line: 86, type: !468)
!496 = !DILocation(line: 86, column: 39, scope: !494)
!497 = !DILocalVariable(name: "val", scope: !494, file: !465, line: 88, type: !29)
!498 = !DILocation(line: 88, column: 15, scope: !494)
!499 = !DILocation(line: 91, column: 32, scope: !494)
!500 = !DILocation(line: 91, column: 35, scope: !494)
!501 = !DILocation(line: 89, column: 5, scope: !494)
!502 = !{i64 756735}
!503 = !DILocation(line: 93, column: 12, scope: !494)
!504 = !DILocation(line: 93, column: 5, scope: !494)
!505 = distinct !DISubprogram(name: "vatomic32_init", scope: !506, file: !506, line: 4190, type: !481, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!506 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!507 = !DILocalVariable(name: "a", arg: 1, scope: !505, file: !506, line: 4190, type: !483)
!508 = !DILocation(line: 4190, column: 29, scope: !505)
!509 = !DILocalVariable(name: "v", arg: 2, scope: !505, file: !506, line: 4190, type: !29)
!510 = !DILocation(line: 4190, column: 42, scope: !505)
!511 = !DILocation(line: 4192, column: 21, scope: !505)
!512 = !DILocation(line: 4192, column: 24, scope: !505)
!513 = !DILocation(line: 4192, column: 5, scope: !505)
!514 = !DILocation(line: 4193, column: 1, scope: !505)
!515 = distinct !DISubprogram(name: "vatomic32_write", scope: !465, file: !465, line: 214, type: !481, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!516 = !DILocalVariable(name: "a", arg: 1, scope: !515, file: !465, line: 214, type: !483)
!517 = !DILocation(line: 214, column: 30, scope: !515)
!518 = !DILocalVariable(name: "v", arg: 2, scope: !515, file: !465, line: 214, type: !29)
!519 = !DILocation(line: 214, column: 43, scope: !515)
!520 = !DILocation(line: 218, column: 32, scope: !515)
!521 = !DILocation(line: 218, column: 44, scope: !515)
!522 = !DILocation(line: 218, column: 47, scope: !515)
!523 = !DILocation(line: 216, column: 5, scope: !515)
!524 = !{i64 760681}
!525 = !DILocation(line: 220, column: 1, scope: !515)
!526 = distinct !DISubprogram(name: "create_threads", scope: !37, file: !37, line: 91, type: !527, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!527 = !DISubroutineType(types: !528)
!528 = !{null, !35, !14, !48, !45}
!529 = !DILocalVariable(name: "threads", arg: 1, scope: !526, file: !37, line: 91, type: !35)
!530 = !DILocation(line: 91, column: 28, scope: !526)
!531 = !DILocalVariable(name: "num_threads", arg: 2, scope: !526, file: !37, line: 91, type: !14)
!532 = !DILocation(line: 91, column: 45, scope: !526)
!533 = !DILocalVariable(name: "fun", arg: 3, scope: !526, file: !37, line: 91, type: !48)
!534 = !DILocation(line: 91, column: 71, scope: !526)
!535 = !DILocalVariable(name: "bind", arg: 4, scope: !526, file: !37, line: 92, type: !45)
!536 = !DILocation(line: 92, column: 24, scope: !526)
!537 = !DILocalVariable(name: "i", scope: !526, file: !37, line: 94, type: !14)
!538 = !DILocation(line: 94, column: 13, scope: !526)
!539 = !DILocation(line: 95, column: 12, scope: !540)
!540 = distinct !DILexicalBlock(scope: !526, file: !37, line: 95, column: 5)
!541 = !DILocation(line: 95, column: 10, scope: !540)
!542 = !DILocation(line: 95, column: 17, scope: !543)
!543 = distinct !DILexicalBlock(scope: !540, file: !37, line: 95, column: 5)
!544 = !DILocation(line: 95, column: 21, scope: !543)
!545 = !DILocation(line: 95, column: 19, scope: !543)
!546 = !DILocation(line: 95, column: 5, scope: !540)
!547 = !DILocation(line: 96, column: 40, scope: !548)
!548 = distinct !DILexicalBlock(scope: !543, file: !37, line: 95, column: 39)
!549 = !DILocation(line: 96, column: 9, scope: !548)
!550 = !DILocation(line: 96, column: 17, scope: !548)
!551 = !DILocation(line: 96, column: 20, scope: !548)
!552 = !DILocation(line: 96, column: 38, scope: !548)
!553 = !DILocation(line: 97, column: 40, scope: !548)
!554 = !DILocation(line: 97, column: 9, scope: !548)
!555 = !DILocation(line: 97, column: 17, scope: !548)
!556 = !DILocation(line: 97, column: 20, scope: !548)
!557 = !DILocation(line: 97, column: 38, scope: !548)
!558 = !DILocation(line: 98, column: 40, scope: !548)
!559 = !DILocation(line: 98, column: 9, scope: !548)
!560 = !DILocation(line: 98, column: 17, scope: !548)
!561 = !DILocation(line: 98, column: 20, scope: !548)
!562 = !DILocation(line: 98, column: 38, scope: !548)
!563 = !DILocation(line: 99, column: 25, scope: !548)
!564 = !DILocation(line: 99, column: 33, scope: !548)
!565 = !DILocation(line: 99, column: 36, scope: !548)
!566 = !DILocation(line: 99, column: 55, scope: !548)
!567 = !DILocation(line: 99, column: 63, scope: !548)
!568 = !DILocation(line: 99, column: 9, scope: !548)
!569 = !DILocation(line: 100, column: 5, scope: !548)
!570 = !DILocation(line: 95, column: 35, scope: !543)
!571 = !DILocation(line: 95, column: 5, scope: !543)
!572 = distinct !{!572, !546, !573, !226}
!573 = !DILocation(line: 100, column: 5, scope: !540)
!574 = !DILocation(line: 101, column: 5, scope: !526)
!575 = !DILocation(line: 102, column: 1, scope: !526)
!576 = distinct !DISubprogram(name: "await_threads", scope: !37, file: !37, line: 105, type: !577, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!577 = !DISubroutineType(types: !578)
!578 = !{null, !35, !14}
!579 = !DILocalVariable(name: "threads", arg: 1, scope: !576, file: !37, line: 105, type: !35)
!580 = !DILocation(line: 105, column: 27, scope: !576)
!581 = !DILocalVariable(name: "num_threads", arg: 2, scope: !576, file: !37, line: 105, type: !14)
!582 = !DILocation(line: 105, column: 44, scope: !576)
!583 = !DILocalVariable(name: "i", scope: !576, file: !37, line: 107, type: !14)
!584 = !DILocation(line: 107, column: 13, scope: !576)
!585 = !DILocation(line: 108, column: 12, scope: !586)
!586 = distinct !DILexicalBlock(scope: !576, file: !37, line: 108, column: 5)
!587 = !DILocation(line: 108, column: 10, scope: !586)
!588 = !DILocation(line: 108, column: 17, scope: !589)
!589 = distinct !DILexicalBlock(scope: !586, file: !37, line: 108, column: 5)
!590 = !DILocation(line: 108, column: 21, scope: !589)
!591 = !DILocation(line: 108, column: 19, scope: !589)
!592 = !DILocation(line: 108, column: 5, scope: !586)
!593 = !DILocation(line: 109, column: 22, scope: !594)
!594 = distinct !DILexicalBlock(scope: !589, file: !37, line: 108, column: 39)
!595 = !DILocation(line: 109, column: 30, scope: !594)
!596 = !DILocation(line: 109, column: 33, scope: !594)
!597 = !DILocation(line: 109, column: 9, scope: !594)
!598 = !DILocation(line: 110, column: 5, scope: !594)
!599 = !DILocation(line: 108, column: 35, scope: !589)
!600 = !DILocation(line: 108, column: 5, scope: !589)
!601 = distinct !{!601, !592, !602, !226}
!602 = !DILocation(line: 110, column: 5, scope: !586)
!603 = !DILocation(line: 111, column: 1, scope: !576)
!604 = distinct !DISubprogram(name: "common_run", scope: !37, file: !37, line: 51, type: !50, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!605 = !DILocalVariable(name: "args", arg: 1, scope: !604, file: !37, line: 51, type: !22)
!606 = !DILocation(line: 51, column: 18, scope: !604)
!607 = !DILocalVariable(name: "run_info", scope: !604, file: !37, line: 53, type: !35)
!608 = !DILocation(line: 53, column: 17, scope: !604)
!609 = !DILocation(line: 53, column: 42, scope: !604)
!610 = !DILocation(line: 55, column: 9, scope: !611)
!611 = distinct !DILexicalBlock(scope: !604, file: !37, line: 55, column: 9)
!612 = !DILocation(line: 55, column: 19, scope: !611)
!613 = !DILocation(line: 55, column: 9, scope: !604)
!614 = !DILocation(line: 56, column: 26, scope: !611)
!615 = !DILocation(line: 56, column: 36, scope: !611)
!616 = !DILocation(line: 56, column: 9, scope: !611)
!617 = !DILocation(line: 58, column: 5, scope: !604)
!618 = distinct !{!618, !617, !619, !226}
!619 = !DILocation(line: 58, column: 25, scope: !604)
!620 = !DILocation(line: 60, column: 12, scope: !604)
!621 = !DILocation(line: 60, column: 22, scope: !604)
!622 = !DILocation(line: 60, column: 38, scope: !604)
!623 = !DILocation(line: 60, column: 48, scope: !604)
!624 = !DILocation(line: 60, column: 30, scope: !604)
!625 = !DILocation(line: 60, column: 5, scope: !604)
!626 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !37, file: !37, line: 69, type: !627, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!627 = !DISubroutineType(types: !628)
!628 = !{null, !14}
!629 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !626, file: !37, line: 69, type: !14)
!630 = !DILocation(line: 69, column: 26, scope: !626)
!631 = !DILocalVariable(name: "number_of_cores", scope: !626, file: !37, line: 72, type: !236)
!632 = !DILocation(line: 72, column: 9, scope: !626)
!633 = !DILocation(line: 72, column: 27, scope: !626)
!634 = !DILocalVariable(name: "set", scope: !626, file: !37, line: 74, type: !635)
!635 = !DIDerivedType(tag: DW_TAG_typedef, name: "cpu_set_t", file: !53, line: 42, baseType: !636)
!636 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !53, line: 39, size: 1024, elements: !637)
!637 = !{!638}
!638 = !DIDerivedType(tag: DW_TAG_member, name: "__bits", scope: !636, file: !53, line: 41, baseType: !639, size: 1024)
!639 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 1024, elements: !640)
!640 = !{!641}
!641 = !DISubrange(count: 16)
!642 = !DILocation(line: 74, column: 15, scope: !626)
!643 = !DILocation(line: 75, column: 5, scope: !626)
!644 = !DILocalVariable(name: "core", scope: !626, file: !37, line: 78, type: !14)
!645 = !DILocation(line: 78, column: 13, scope: !626)
!646 = !DILocation(line: 78, column: 20, scope: !626)
!647 = !DILocation(line: 78, column: 44, scope: !626)
!648 = !DILocation(line: 78, column: 33, scope: !626)
!649 = !DILocation(line: 78, column: 31, scope: !626)
!650 = !DILocalVariable(name: "__cpu", scope: !651, file: !37, line: 80, type: !16)
!651 = distinct !DILexicalBlock(scope: !626, file: !37, line: 80, column: 5)
!652 = !DILocation(line: 80, column: 5, scope: !651)
!653 = !DILocation(line: 82, column: 9, scope: !654)
!654 = distinct !DILexicalBlock(scope: !626, file: !37, line: 82, column: 9)
!655 = !DILocation(line: 82, column: 49, scope: !654)
!656 = !DILocation(line: 82, column: 9, scope: !626)
!657 = !DILocation(line: 83, column: 9, scope: !658)
!658 = distinct !DILexicalBlock(scope: !659, file: !37, line: 83, column: 9)
!659 = distinct !DILexicalBlock(scope: !660, file: !37, line: 83, column: 9)
!660 = distinct !DILexicalBlock(scope: !654, file: !37, line: 82, column: 54)
!661 = !DILocation(line: 88, column: 1, scope: !626)
!662 = distinct !DISubprogram(name: "vatomic32_read", scope: !465, file: !465, line: 70, type: !466, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !192)
!663 = !DILocalVariable(name: "a", arg: 1, scope: !662, file: !465, line: 70, type: !468)
!664 = !DILocation(line: 70, column: 35, scope: !662)
!665 = !DILocalVariable(name: "val", scope: !662, file: !465, line: 72, type: !29)
!666 = !DILocation(line: 72, column: 15, scope: !662)
!667 = !DILocation(line: 75, column: 32, scope: !662)
!668 = !DILocation(line: 75, column: 35, scope: !662)
!669 = !DILocation(line: 73, column: 5, scope: !662)
!670 = !{i64 756233}
!671 = !DILocation(line: 77, column: 12, scope: !662)
!672 = !DILocation(line: 77, column: 5, scope: !662)
