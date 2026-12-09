; ModuleID = '/opt/libvsync/test/spinlock/mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/mcslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.mcslock_s = type { %struct.vatomicptr_s, [120 x i8] }
%struct.vatomicptr_s = type { ptr }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s, [116 x i8] }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !67
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !34
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !50
@lock = dso_local global %struct.mcslock_s { %struct.vatomicptr_s zeroinitializer, [120 x i8] undef }, align 128, !dbg !55
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 128, !dbg !62

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !77 {
  ret void, !dbg !80
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !81 {
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !83 {
  ret void, !dbg !84
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !85 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !86
  %2 = add i32 %1, 1, !dbg !86
  store i32 %2, ptr @g_cs_x, align 4, !dbg !86
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !87
  %4 = add i32 %3, 1, !dbg !87
  store i32 %4, ptr @g_cs_y, align 4, !dbg !87
  ret void, !dbg !88
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !89 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !90
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !90
  %3 = icmp eq i32 %1, %2, !dbg !90
  br i1 %3, label %4, label %5, !dbg !93

4:                                                ; preds = %0
  br label %6, !dbg !93

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !90
  unreachable, !dbg !90

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !94
  %8 = icmp eq i32 %7, 4, !dbg !94
  br i1 %8, label %9, label %10, !dbg !97

9:                                                ; preds = %6
  br label %11, !dbg !97

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !94
  unreachable, !dbg !94

11:                                               ; preds = %9
  ret void, !dbg !98
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !99 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !104, !DIExpression(), !108)
  call void @init(), !dbg !109
    #dbg_declare(ptr %3, !110, !DIExpression(), !112)
  store i64 0, ptr %3, align 8, !dbg !112
  br label %5, !dbg !113

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !114
  %7 = icmp ult i64 %6, 3, !dbg !116
  br i1 %7, label %8, label %17, !dbg !117

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !118
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !120
  %11 = load i64, ptr %3, align 8, !dbg !121
  %12 = inttoptr i64 %11 to ptr, !dbg !122
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !123
  br label %14, !dbg !124

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !125
  %16 = add i64 %15, 1, !dbg !125
  store i64 %16, ptr %3, align 8, !dbg !125
  br label %5, !dbg !126, !llvm.loop !127

17:                                               ; preds = %5
  call void @post(), !dbg !130
    #dbg_declare(ptr %4, !131, !DIExpression(), !133)
  store i64 0, ptr %4, align 8, !dbg !133
  br label %18, !dbg !134

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !135
  %20 = icmp ult i64 %19, 3, !dbg !137
  br i1 %20, label %21, label %29, !dbg !138

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !139
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !141
  %24 = load i64, ptr %23, align 8, !dbg !141
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !142
  br label %26, !dbg !143

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !144
  %28 = add i64 %27, 1, !dbg !144
  store i64 %28, ptr %4, align 8, !dbg !144
  br label %18, !dbg !145, !llvm.loop !146

29:                                               ; preds = %18
  call void @check(), !dbg !148
  call void @fini(), !dbg !149
  ret i32 0, !dbg !150
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !151 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !154, !DIExpression(), !155)
    #dbg_declare(ptr %3, !156, !DIExpression(), !157)
  %7 = load ptr, ptr %2, align 8, !dbg !158
  %8 = ptrtoint ptr %7 to i64, !dbg !159
  %9 = trunc i64 %8 to i32, !dbg !159
  store i32 %9, ptr %3, align 4, !dbg !157
    #dbg_declare(ptr %4, !160, !DIExpression(), !162)
  store i32 0, ptr %4, align 4, !dbg !162
  br label %10, !dbg !163

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !164
  %12 = icmp eq i32 %11, 0, !dbg !166
  br i1 %12, label %22, label %13, !dbg !167

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !168
  %15 = icmp eq i32 %14, 1, !dbg !168
  br i1 %15, label %16, label %20, !dbg !168

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !168
  %18 = add i32 %17, 1, !dbg !168
  %19 = icmp ult i32 %18, 2, !dbg !168
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !169
  br label %22, !dbg !167

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !170

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !171, !DIExpression(), !174)
  store i32 0, ptr %5, align 4, !dbg !174
  br label %25, !dbg !175

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !176
  %27 = icmp eq i32 %26, 0, !dbg !178
  br i1 %27, label %37, label %28, !dbg !179

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !180
  %30 = icmp eq i32 %29, 1, !dbg !180
  br i1 %30, label %31, label %35, !dbg !180

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !180
  %33 = add i32 %32, 1, !dbg !180
  %34 = icmp ult i32 %33, 1, !dbg !180
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !181
  br label %37, !dbg !179

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !182

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !183
  call void @acquire(i32 noundef %40), !dbg !185
  call void @cs(), !dbg !186
  br label %41, !dbg !187

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !188
  %43 = add nsw i32 %42, 1, !dbg !188
  store i32 %43, ptr %5, align 4, !dbg !188
  br label %25, !dbg !189, !llvm.loop !190

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !192, !DIExpression(), !194)
  store i32 0, ptr %6, align 4, !dbg !194
  br label %45, !dbg !195

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !196
  %47 = icmp eq i32 %46, 0, !dbg !198
  br i1 %47, label %57, label %48, !dbg !199

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !200
  %50 = icmp eq i32 %49, 1, !dbg !200
  br i1 %50, label %51, label %55, !dbg !200

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !200
  %53 = add i32 %52, 1, !dbg !200
  %54 = icmp ult i32 %53, 1, !dbg !200
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !201
  br label %57, !dbg !199

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !202

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !203
  call void @release(i32 noundef %60), !dbg !205
  br label %61, !dbg !206

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !207
  %63 = add nsw i32 %62, 1, !dbg !207
  store i32 %63, ptr %6, align 4, !dbg !207
  br label %45, !dbg !208, !llvm.loop !209

64:                                               ; preds = %57
  br label %65, !dbg !211

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !212
  %67 = add nsw i32 %66, 1, !dbg !212
  store i32 %67, ptr %4, align 4, !dbg !212
  br label %10, !dbg !213, !llvm.loop !214

68:                                               ; preds = %22
  ret ptr null, !dbg !216
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !217 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !220, !DIExpression(), !221)
  %4 = load i32, ptr %2, align 4, !dbg !222
  %5 = icmp eq i32 %4, 2, !dbg !224
  br i1 %5, label %6, label %14, !dbg !225

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !226, !DIExpression(), !230)
  %7 = load i32, ptr %2, align 4, !dbg !231
  %8 = zext i32 %7 to i64, !dbg !232
  %9 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %8, !dbg !232
  %10 = call i1 @mcslock_tryacquire(ptr noundef @lock, ptr noundef %9), !dbg !233
  %11 = zext i1 %10 to i8, !dbg !230
  store i8 %11, ptr %3, align 1, !dbg !230
  %12 = load i8, ptr %3, align 1, !dbg !234
  %13 = trunc i8 %12 to i1, !dbg !234
  call void @verification_assume(i1 noundef %13), !dbg !235
  br label %18, !dbg !236

14:                                               ; preds = %1
  %15 = load i32, ptr %2, align 4, !dbg !237
  %16 = zext i32 %15 to i64, !dbg !239
  %17 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %16, !dbg !239
  call void @mcslock_acquire(ptr noundef @lock, ptr noundef %17), !dbg !240
  br label %18

18:                                               ; preds = %14, %6
  ret void, !dbg !241
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @mcslock_tryacquire(ptr noundef %0, ptr noundef %1) #0 !dbg !242 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !246, !DIExpression(), !247)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !248, !DIExpression(), !249)
    #dbg_declare(ptr %5, !250, !DIExpression(), !251)
  %6 = load ptr, ptr %4, align 8, !dbg !252
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !253
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !254
  %8 = load ptr, ptr %4, align 8, !dbg !255
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !256
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !257
  %10 = load ptr, ptr %3, align 8, !dbg !258
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !259
  %12 = load ptr, ptr %4, align 8, !dbg !260
  %13 = call ptr @vatomicptr_cmpxchg(ptr noundef %11, ptr noundef null, ptr noundef %12), !dbg !261
  store ptr %13, ptr %5, align 8, !dbg !262
  %14 = load ptr, ptr %5, align 8, !dbg !263
  %15 = icmp eq ptr %14, null, !dbg !264
  ret i1 %15, !dbg !265
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_assume(i1 noundef %0) #0 !dbg !266 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !270, !DIExpression(), !271)
  br label %4, !dbg !272

4:                                                ; preds = %1
  br label %5, !dbg !273

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1, !dbg !275
  %7 = trunc i8 %6 to i1, !dbg !275
  br label %8, !dbg !275

8:                                                ; preds = %5
  br label %9, !dbg !277

9:                                                ; preds = %8
  br label %10, !dbg !275

10:                                               ; preds = %9
  br label %11, !dbg !273

11:                                               ; preds = %10
  ret void, !dbg !279
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !280 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !283, !DIExpression(), !284)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !285, !DIExpression(), !286)
    #dbg_declare(ptr %5, !287, !DIExpression(), !288)
  %6 = load ptr, ptr %4, align 8, !dbg !289
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !290
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !291
  %8 = load ptr, ptr %4, align 8, !dbg !292
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !293
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !294
  %10 = load ptr, ptr %3, align 8, !dbg !295
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !296
  %12 = load ptr, ptr %4, align 8, !dbg !297
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !298
  store ptr %13, ptr %5, align 8, !dbg !299
  %14 = load ptr, ptr %5, align 8, !dbg !300
  %15 = icmp ne ptr %14, null, !dbg !300
  br i1 %15, label %16, label %23, !dbg !302

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 8, !dbg !303
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !305
  %19 = load ptr, ptr %4, align 8, !dbg !306
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !307
  %20 = load ptr, ptr %4, align 8, !dbg !308
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !309
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !310
  br label %23, !dbg !311

23:                                               ; preds = %16, %2
  ret void, !dbg !312
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !313 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !314, !DIExpression(), !315)
  %3 = load i32, ptr %2, align 4, !dbg !316
  %4 = zext i32 %3 to i64, !dbg !317
  %5 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %4, !dbg !317
  call void @mcslock_release(ptr noundef @lock, ptr noundef %5), !dbg !318
  ret void, !dbg !319
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !320 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !321, !DIExpression(), !322)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !323, !DIExpression(), !324)
    #dbg_declare(ptr %5, !325, !DIExpression(), !326)
  %6 = load ptr, ptr %4, align 8, !dbg !327
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !329
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !330
  %9 = icmp eq ptr %8, null, !dbg !331
  br i1 %9, label %10, label %23, !dbg !332

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 8, !dbg !333
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !335
  %13 = load ptr, ptr %4, align 8, !dbg !336
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !337
  store ptr %14, ptr %5, align 8, !dbg !338
  %15 = load ptr, ptr %5, align 8, !dbg !339
  %16 = load ptr, ptr %4, align 8, !dbg !341
  %17 = icmp eq ptr %15, %16, !dbg !342
  br i1 %17, label %18, label %19, !dbg !343

18:                                               ; preds = %10
  br label %29, !dbg !344

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 8, !dbg !346
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !347
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !348
  br label %23, !dbg !349

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 8, !dbg !350
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !351
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !352
  store ptr %26, ptr %5, align 8, !dbg !353
  %27 = load ptr, ptr %5, align 8, !dbg !354
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !355
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !356
  br label %29, !dbg !357

29:                                               ; preds = %23, %18
  ret void, !dbg !357
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !358 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !363, !DIExpression(), !364)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !365, !DIExpression(), !366)
  %5 = load ptr, ptr %4, align 8, !dbg !367
  %6 = load ptr, ptr %3, align 8, !dbg !368
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !369
  call void asm sideeffect "str ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !370, !srcloc !371
  ret void, !dbg !372
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !373 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !377, !DIExpression(), !378)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !379, !DIExpression(), !380)
  %5 = load i32, ptr %4, align 4, !dbg !381
  %6 = load ptr, ptr %3, align 8, !dbg !382
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !383
  call void asm sideeffect "str ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !384, !srcloc !385
  ret void, !dbg !386
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !387 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !391, !DIExpression(), !392)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !393, !DIExpression(), !394)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !395, !DIExpression(), !396)
    #dbg_declare(ptr %7, !397, !DIExpression(), !398)
    #dbg_declare(ptr %8, !399, !DIExpression(), !400)
  %9 = load ptr, ptr %6, align 8, !dbg !401
  %10 = load ptr, ptr %5, align 8, !dbg !402
  %11 = load ptr, ptr %4, align 8, !dbg !403
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !404
  %13 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:x}, $4\0Acmp ${0:x}, ${3:x}\0Ab.ne 2f\0Astlxr  ${1:w}, ${2:x}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !405, !srcloc !406
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !405
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !405
  store ptr %14, ptr %7, align 8, !dbg !405
  store i32 %15, ptr %8, align 4, !dbg !405
  %16 = load ptr, ptr %7, align 8, !dbg !407
  ret ptr %16, !dbg !408
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !409 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !412, !DIExpression(), !413)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !414, !DIExpression(), !415)
    #dbg_declare(ptr %5, !416, !DIExpression(), !417)
    #dbg_declare(ptr %6, !418, !DIExpression(), !419)
  %7 = load ptr, ptr %4, align 8, !dbg !420
  %8 = load ptr, ptr %3, align 8, !dbg !421
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !422
  %10 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $3\0A1:\0Aldaxr ${0:x}, $3\0Astlxr  ${1:w}, ${2:x}, $3\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,*Q,~{memory}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !423, !srcloc !424
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !423
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !423
  store ptr %11, ptr %5, align 8, !dbg !423
  store i32 %12, ptr %6, align 4, !dbg !423
  %13 = load ptr, ptr %5, align 8, !dbg !425
  ret ptr %13, !dbg !426
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !427 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !428, !DIExpression(), !429)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !430, !DIExpression(), !431)
  %5 = load ptr, ptr %4, align 8, !dbg !432
  %6 = load ptr, ptr %3, align 8, !dbg !433
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !434
  call void asm sideeffect "stlr ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !435, !srcloc !436
  ret void, !dbg !437
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !438 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !443, !DIExpression(), !444)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !445, !DIExpression(), !446)
    #dbg_declare(ptr %5, !447, !DIExpression(), !448)
  %6 = load i32, ptr %4, align 4, !dbg !449
  %7 = load ptr, ptr %3, align 8, !dbg !450
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !451
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !452, !srcloc !453
  store i32 %9, ptr %5, align 4, !dbg !452
  %10 = load i32, ptr %5, align 4, !dbg !454
  ret i32 %10, !dbg !455
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !456 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !461, !DIExpression(), !462)
    #dbg_declare(ptr %3, !463, !DIExpression(), !464)
  %4 = load ptr, ptr %2, align 8, !dbg !465
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !466
  %6 = call ptr asm sideeffect "ldr ${0:x}, $1", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !467, !srcloc !468
  store ptr %6, ptr %3, align 8, !dbg !467
  %7 = load ptr, ptr %3, align 8, !dbg !469
  ret ptr %7, !dbg !470
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !471 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !472, !DIExpression(), !473)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !474, !DIExpression(), !475)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !476, !DIExpression(), !477)
    #dbg_declare(ptr %7, !478, !DIExpression(), !479)
    #dbg_declare(ptr %8, !480, !DIExpression(), !481)
  %9 = load ptr, ptr %6, align 8, !dbg !482
  %10 = load ptr, ptr %5, align 8, !dbg !483
  %11 = load ptr, ptr %4, align 8, !dbg !484
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !485
  %13 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:x}, $4\0Acmp ${0:x}, ${3:x}\0Ab.ne 2f\0Astlxr  ${1:w}, ${2:x}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !486, !srcloc !487
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !486
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !486
  store ptr %14, ptr %7, align 8, !dbg !486
  store i32 %15, ptr %8, align 4, !dbg !486
  %16 = load ptr, ptr %7, align 8, !dbg !488
  ret ptr %16, !dbg !489
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !490 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !493, !DIExpression(), !494)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !495, !DIExpression(), !496)
    #dbg_declare(ptr %5, !497, !DIExpression(), !498)
  %6 = load ptr, ptr %4, align 8, !dbg !499
  %7 = load ptr, ptr %3, align 8, !dbg !500
  %8 = getelementptr inbounds %struct.vatomicptr_s, ptr %7, i32 0, i32 0, !dbg !501
  %9 = call ptr asm sideeffect "ldr ${0:x}, $2\0Acmp ${0:x}, ${1:x}\0Ab.ne 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:x}, $2\0Acmp ${0:x},  ${1:x}\0Ab.eq 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(ptr %6, ptr elementtype(ptr) %8) #5, !dbg !502, !srcloc !503
  store ptr %9, ptr %5, align 8, !dbg !502
  %10 = load ptr, ptr %5, align 8, !dbg !504
  ret ptr %10, !dbg !505
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !506 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !507, !DIExpression(), !508)
    #dbg_declare(ptr %3, !509, !DIExpression(), !510)
  %4 = load ptr, ptr %2, align 8, !dbg !511
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !512
  %6 = call ptr asm sideeffect "ldar ${0:x}, $1", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !513, !srcloc !514
  store ptr %6, ptr %3, align 8, !dbg !513
  %7 = load ptr, ptr %3, align 8, !dbg !515
  ret ptr %7, !dbg !516
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !517 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !518, !DIExpression(), !519)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !520, !DIExpression(), !521)
  %5 = load i32, ptr %4, align 4, !dbg !522
  %6 = load ptr, ptr %3, align 8, !dbg !523
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !524
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !525, !srcloc !526
  ret void, !dbg !527
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!69, !70, !71, !72, !73, !74, !75}
!llvm.ident = !{!76}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !36, line: 105, type: !27, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !33, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "a6d4c87bdce0c5f57192e026bf4335ff")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcs_node_t", file: !13, line: 35, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9d99c35ff9bf408394d7b0e7228e6dd0")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcs_node_s", file: !13, line: 32, size: 1024, align: 1024, elements: !15)
!15 = !{!16, !22}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 33, baseType: !17, size: 64, align: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 64, align: 64, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !14, file: !13, line: 34, baseType: !23, size: 32, align: 32, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !24)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !25)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !24, file: !18, line: 34, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !28)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !29, line: 26, baseType: !30)
!29 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !31, line: 42, baseType: !32)
!31 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!32 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!33 = !{!34, !41, !46, !50, !55, !62, !0, !67}
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !37, isLocal: true, isDefinition: true)
!36 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !39)
!38 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 408, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 51)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 136, elements: !39)
!49 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !36, line: 118, type: !52, isLocal: true, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 176, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 22)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !57, line: 11, type: !58, isLocal: false, isDefinition: true)
!57 = !DIFile(filename: "libvsync/test/spinlock/mcslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "a6d4c87bdce0c5f57192e026bf4335ff")
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcslock_t", file: !13, line: 40, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !13, line: 38, size: 1024, align: 1024, elements: !60)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !59, file: !13, line: 39, baseType: !17, size: 64, align: 64)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !57, line: 12, type: !64, isLocal: false, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 3072, align: 1024, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 3)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !36, line: 106, type: !27, isLocal: true, isDefinition: true)
!69 = !{i32 7, !"Dwarf Version", i32 5}
!70 = !{i32 2, !"Debug Info Version", i32 3}
!71 = !{i32 1, !"wchar_size", i32 4}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"PIE Level", i32 2}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{i32 7, !"frame-pointer", i32 1}
!76 = !{!"Debian clang version 19.1.7 (3+b1)"}
!77 = distinct !DISubprogram(name: "init", scope: !36, file: !36, line: 73, type: !78, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DISubroutineType(types: !79)
!79 = !{null}
!80 = !DILocation(line: 75, column: 1, scope: !77)
!81 = distinct !DISubprogram(name: "post", scope: !36, file: !36, line: 82, type: !78, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!82 = !DILocation(line: 84, column: 1, scope: !81)
!83 = distinct !DISubprogram(name: "fini", scope: !36, file: !36, line: 91, type: !78, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 93, column: 1, scope: !83)
!85 = distinct !DISubprogram(name: "cs", scope: !36, file: !36, line: 109, type: !78, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!86 = !DILocation(line: 111, column: 11, scope: !85)
!87 = !DILocation(line: 112, column: 11, scope: !85)
!88 = !DILocation(line: 113, column: 1, scope: !85)
!89 = distinct !DISubprogram(name: "check", scope: !36, file: !36, line: 115, type: !78, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!90 = !DILocation(line: 117, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !36, line: 117, column: 5)
!92 = distinct !DILexicalBlock(scope: !89, file: !36, line: 117, column: 5)
!93 = !DILocation(line: 117, column: 5, scope: !92)
!94 = !DILocation(line: 118, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !96, file: !36, line: 118, column: 5)
!96 = distinct !DILexicalBlock(scope: !89, file: !36, line: 118, column: 5)
!97 = !DILocation(line: 118, column: 5, scope: !96)
!98 = !DILocation(line: 119, column: 1, scope: !89)
!99 = distinct !DISubprogram(name: "main", scope: !36, file: !36, line: 145, type: !100, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!100 = !DISubroutineType(types: !101)
!101 = !{!102}
!102 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!103 = !{}
!104 = !DILocalVariable(name: "t", scope: !99, file: !36, line: 147, type: !105)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 192, elements: !65)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !107, line: 27, baseType: !10)
!107 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!108 = !DILocation(line: 147, column: 15, scope: !99)
!109 = !DILocation(line: 154, column: 5, scope: !99)
!110 = !DILocalVariable(name: "i", scope: !111, file: !36, line: 156, type: !6)
!111 = distinct !DILexicalBlock(scope: !99, file: !36, line: 156, column: 5)
!112 = !DILocation(line: 156, column: 21, scope: !111)
!113 = !DILocation(line: 156, column: 10, scope: !111)
!114 = !DILocation(line: 156, column: 28, scope: !115)
!115 = distinct !DILexicalBlock(scope: !111, file: !36, line: 156, column: 5)
!116 = !DILocation(line: 156, column: 30, scope: !115)
!117 = !DILocation(line: 156, column: 5, scope: !111)
!118 = !DILocation(line: 157, column: 33, scope: !119)
!119 = distinct !DILexicalBlock(scope: !115, file: !36, line: 156, column: 47)
!120 = !DILocation(line: 157, column: 31, scope: !119)
!121 = !DILocation(line: 157, column: 53, scope: !119)
!122 = !DILocation(line: 157, column: 45, scope: !119)
!123 = !DILocation(line: 157, column: 15, scope: !119)
!124 = !DILocation(line: 158, column: 5, scope: !119)
!125 = !DILocation(line: 156, column: 43, scope: !115)
!126 = !DILocation(line: 156, column: 5, scope: !115)
!127 = distinct !{!127, !117, !128, !129}
!128 = !DILocation(line: 158, column: 5, scope: !111)
!129 = !{!"llvm.loop.mustprogress"}
!130 = !DILocation(line: 160, column: 5, scope: !99)
!131 = !DILocalVariable(name: "i", scope: !132, file: !36, line: 162, type: !6)
!132 = distinct !DILexicalBlock(scope: !99, file: !36, line: 162, column: 5)
!133 = !DILocation(line: 162, column: 21, scope: !132)
!134 = !DILocation(line: 162, column: 10, scope: !132)
!135 = !DILocation(line: 162, column: 28, scope: !136)
!136 = distinct !DILexicalBlock(scope: !132, file: !36, line: 162, column: 5)
!137 = !DILocation(line: 162, column: 30, scope: !136)
!138 = !DILocation(line: 162, column: 5, scope: !132)
!139 = !DILocation(line: 163, column: 30, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !36, line: 162, column: 47)
!141 = !DILocation(line: 163, column: 28, scope: !140)
!142 = !DILocation(line: 163, column: 15, scope: !140)
!143 = !DILocation(line: 164, column: 5, scope: !140)
!144 = !DILocation(line: 162, column: 43, scope: !136)
!145 = !DILocation(line: 162, column: 5, scope: !136)
!146 = distinct !{!146, !138, !147, !129}
!147 = !DILocation(line: 164, column: 5, scope: !132)
!148 = !DILocation(line: 171, column: 5, scope: !99)
!149 = !DILocation(line: 172, column: 5, scope: !99)
!150 = !DILocation(line: 174, column: 5, scope: !99)
!151 = distinct !DISubprogram(name: "run", scope: !36, file: !36, line: 123, type: !152, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!152 = !DISubroutineType(types: !153)
!153 = !{!5, !5}
!154 = !DILocalVariable(name: "arg", arg: 1, scope: !151, file: !36, line: 123, type: !5)
!155 = !DILocation(line: 123, column: 11, scope: !151)
!156 = !DILocalVariable(name: "tid", scope: !151, file: !36, line: 125, type: !27)
!157 = !DILocation(line: 125, column: 15, scope: !151)
!158 = !DILocation(line: 125, column: 33, scope: !151)
!159 = !DILocation(line: 125, column: 21, scope: !151)
!160 = !DILocalVariable(name: "i", scope: !161, file: !36, line: 129, type: !102)
!161 = distinct !DILexicalBlock(scope: !151, file: !36, line: 129, column: 5)
!162 = !DILocation(line: 129, column: 14, scope: !161)
!163 = !DILocation(line: 129, column: 10, scope: !161)
!164 = !DILocation(line: 129, column: 21, scope: !165)
!165 = distinct !DILexicalBlock(scope: !161, file: !36, line: 129, column: 5)
!166 = !DILocation(line: 129, column: 23, scope: !165)
!167 = !DILocation(line: 129, column: 28, scope: !165)
!168 = !DILocation(line: 129, column: 31, scope: !165)
!169 = !DILocation(line: 0, scope: !165)
!170 = !DILocation(line: 129, column: 5, scope: !161)
!171 = !DILocalVariable(name: "j", scope: !172, file: !36, line: 133, type: !102)
!172 = distinct !DILexicalBlock(scope: !173, file: !36, line: 133, column: 9)
!173 = distinct !DILexicalBlock(scope: !165, file: !36, line: 129, column: 63)
!174 = !DILocation(line: 133, column: 18, scope: !172)
!175 = !DILocation(line: 133, column: 14, scope: !172)
!176 = !DILocation(line: 133, column: 25, scope: !177)
!177 = distinct !DILexicalBlock(scope: !172, file: !36, line: 133, column: 9)
!178 = !DILocation(line: 133, column: 27, scope: !177)
!179 = !DILocation(line: 133, column: 32, scope: !177)
!180 = !DILocation(line: 133, column: 35, scope: !177)
!181 = !DILocation(line: 0, scope: !177)
!182 = !DILocation(line: 133, column: 9, scope: !172)
!183 = !DILocation(line: 134, column: 21, scope: !184)
!184 = distinct !DILexicalBlock(scope: !177, file: !36, line: 133, column: 67)
!185 = !DILocation(line: 134, column: 13, scope: !184)
!186 = !DILocation(line: 135, column: 13, scope: !184)
!187 = !DILocation(line: 136, column: 9, scope: !184)
!188 = !DILocation(line: 133, column: 63, scope: !177)
!189 = !DILocation(line: 133, column: 9, scope: !177)
!190 = distinct !{!190, !182, !191, !129}
!191 = !DILocation(line: 136, column: 9, scope: !172)
!192 = !DILocalVariable(name: "j", scope: !193, file: !36, line: 137, type: !102)
!193 = distinct !DILexicalBlock(scope: !173, file: !36, line: 137, column: 9)
!194 = !DILocation(line: 137, column: 18, scope: !193)
!195 = !DILocation(line: 137, column: 14, scope: !193)
!196 = !DILocation(line: 137, column: 25, scope: !197)
!197 = distinct !DILexicalBlock(scope: !193, file: !36, line: 137, column: 9)
!198 = !DILocation(line: 137, column: 27, scope: !197)
!199 = !DILocation(line: 137, column: 32, scope: !197)
!200 = !DILocation(line: 137, column: 35, scope: !197)
!201 = !DILocation(line: 0, scope: !197)
!202 = !DILocation(line: 137, column: 9, scope: !193)
!203 = !DILocation(line: 138, column: 21, scope: !204)
!204 = distinct !DILexicalBlock(scope: !197, file: !36, line: 137, column: 67)
!205 = !DILocation(line: 138, column: 13, scope: !204)
!206 = !DILocation(line: 139, column: 9, scope: !204)
!207 = !DILocation(line: 137, column: 63, scope: !197)
!208 = !DILocation(line: 137, column: 9, scope: !197)
!209 = distinct !{!209, !202, !210, !129}
!210 = !DILocation(line: 139, column: 9, scope: !193)
!211 = !DILocation(line: 140, column: 5, scope: !173)
!212 = !DILocation(line: 129, column: 59, scope: !165)
!213 = !DILocation(line: 129, column: 5, scope: !165)
!214 = distinct !{!214, !170, !215, !129}
!215 = !DILocation(line: 140, column: 5, scope: !161)
!216 = !DILocation(line: 141, column: 5, scope: !151)
!217 = distinct !DISubprogram(name: "acquire", scope: !57, file: !57, line: 15, type: !218, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!218 = !DISubroutineType(types: !219)
!219 = !{null, !27}
!220 = !DILocalVariable(name: "tid", arg: 1, scope: !217, file: !57, line: 15, type: !27)
!221 = !DILocation(line: 15, column: 19, scope: !217)
!222 = !DILocation(line: 17, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !217, file: !57, line: 17, column: 9)
!224 = !DILocation(line: 17, column: 13, scope: !223)
!225 = !DILocation(line: 17, column: 9, scope: !217)
!226 = !DILocalVariable(name: "acquired", scope: !227, file: !57, line: 19, type: !228)
!227 = distinct !DILexicalBlock(scope: !223, file: !57, line: 17, column: 30)
!228 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !229)
!229 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!230 = !DILocation(line: 19, column: 17, scope: !227)
!231 = !DILocation(line: 19, column: 61, scope: !227)
!232 = !DILocation(line: 19, column: 55, scope: !227)
!233 = !DILocation(line: 19, column: 28, scope: !227)
!234 = !DILocation(line: 20, column: 29, scope: !227)
!235 = !DILocation(line: 20, column: 9, scope: !227)
!236 = !DILocation(line: 24, column: 5, scope: !227)
!237 = !DILocation(line: 25, column: 39, scope: !238)
!238 = distinct !DILexicalBlock(scope: !223, file: !57, line: 24, column: 12)
!239 = !DILocation(line: 25, column: 33, scope: !238)
!240 = !DILocation(line: 25, column: 9, scope: !238)
!241 = !DILocation(line: 27, column: 1, scope: !217)
!242 = distinct !DISubprogram(name: "mcslock_tryacquire", scope: !13, file: !13, line: 70, type: !243, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!243 = !DISubroutineType(types: !244)
!244 = !{!228, !245, !11}
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!246 = !DILocalVariable(name: "l", arg: 1, scope: !242, file: !13, line: 70, type: !245)
!247 = !DILocation(line: 70, column: 31, scope: !242)
!248 = !DILocalVariable(name: "node", arg: 2, scope: !242, file: !13, line: 70, type: !11)
!249 = !DILocation(line: 70, column: 46, scope: !242)
!250 = !DILocalVariable(name: "pred", scope: !242, file: !13, line: 72, type: !11)
!251 = !DILocation(line: 72, column: 17, scope: !242)
!252 = !DILocation(line: 74, column: 27, scope: !242)
!253 = !DILocation(line: 74, column: 33, scope: !242)
!254 = !DILocation(line: 74, column: 5, scope: !242)
!255 = !DILocation(line: 75, column: 26, scope: !242)
!256 = !DILocation(line: 75, column: 32, scope: !242)
!257 = !DILocation(line: 75, column: 5, scope: !242)
!258 = !DILocation(line: 77, column: 46, scope: !242)
!259 = !DILocation(line: 77, column: 49, scope: !242)
!260 = !DILocation(line: 77, column: 61, scope: !242)
!261 = !DILocation(line: 77, column: 26, scope: !242)
!262 = !DILocation(line: 77, column: 10, scope: !242)
!263 = !DILocation(line: 79, column: 12, scope: !242)
!264 = !DILocation(line: 79, column: 17, scope: !242)
!265 = !DILocation(line: 79, column: 5, scope: !242)
!266 = distinct !DISubprogram(name: "verification_assume", scope: !267, file: !267, line: 123, type: !268, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!267 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!268 = !DISubroutineType(types: !269)
!269 = !{null, !228}
!270 = !DILocalVariable(name: "condition", arg: 1, scope: !266, file: !267, line: 123, type: !228)
!271 = !DILocation(line: 123, column: 29, scope: !266)
!272 = !DILocation(line: 125, column: 5, scope: !266)
!273 = !DILocation(line: 125, column: 5, scope: !274)
!274 = distinct !DILexicalBlock(scope: !266, file: !267, line: 125, column: 5)
!275 = !DILocation(line: 125, column: 5, scope: !276)
!276 = distinct !DILexicalBlock(scope: !274, file: !267, line: 125, column: 5)
!277 = !DILocation(line: 125, column: 5, scope: !278)
!278 = distinct !DILexicalBlock(scope: !276, file: !267, line: 125, column: 5)
!279 = !DILocation(line: 126, column: 1, scope: !266)
!280 = distinct !DISubprogram(name: "mcslock_acquire", scope: !13, file: !13, line: 89, type: !281, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!281 = !DISubroutineType(types: !282)
!282 = !{null, !245, !11}
!283 = !DILocalVariable(name: "l", arg: 1, scope: !280, file: !13, line: 89, type: !245)
!284 = !DILocation(line: 89, column: 28, scope: !280)
!285 = !DILocalVariable(name: "node", arg: 2, scope: !280, file: !13, line: 89, type: !11)
!286 = !DILocation(line: 89, column: 43, scope: !280)
!287 = !DILocalVariable(name: "pred", scope: !280, file: !13, line: 91, type: !11)
!288 = !DILocation(line: 91, column: 17, scope: !280)
!289 = !DILocation(line: 93, column: 27, scope: !280)
!290 = !DILocation(line: 93, column: 33, scope: !280)
!291 = !DILocation(line: 93, column: 5, scope: !280)
!292 = !DILocation(line: 94, column: 26, scope: !280)
!293 = !DILocation(line: 94, column: 32, scope: !280)
!294 = !DILocation(line: 94, column: 5, scope: !280)
!295 = !DILocation(line: 96, column: 43, scope: !280)
!296 = !DILocation(line: 96, column: 46, scope: !280)
!297 = !DILocation(line: 96, column: 52, scope: !280)
!298 = !DILocation(line: 96, column: 26, scope: !280)
!299 = !DILocation(line: 96, column: 10, scope: !280)
!300 = !DILocation(line: 97, column: 9, scope: !301)
!301 = distinct !DILexicalBlock(scope: !280, file: !13, line: 97, column: 9)
!302 = !DILocation(line: 97, column: 9, scope: !280)
!303 = !DILocation(line: 98, column: 31, scope: !304)
!304 = distinct !DILexicalBlock(scope: !301, file: !13, line: 97, column: 15)
!305 = !DILocation(line: 98, column: 37, scope: !304)
!306 = !DILocation(line: 98, column: 43, scope: !304)
!307 = !DILocation(line: 98, column: 9, scope: !304)
!308 = !DILocation(line: 99, column: 33, scope: !304)
!309 = !DILocation(line: 99, column: 39, scope: !304)
!310 = !DILocation(line: 99, column: 9, scope: !304)
!311 = !DILocation(line: 100, column: 5, scope: !304)
!312 = !DILocation(line: 101, column: 1, scope: !280)
!313 = distinct !DISubprogram(name: "release", scope: !57, file: !57, line: 30, type: !218, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!314 = !DILocalVariable(name: "tid", arg: 1, scope: !313, file: !57, line: 30, type: !27)
!315 = !DILocation(line: 30, column: 19, scope: !313)
!316 = !DILocation(line: 32, column: 35, scope: !313)
!317 = !DILocation(line: 32, column: 29, scope: !313)
!318 = !DILocation(line: 32, column: 5, scope: !313)
!319 = !DILocation(line: 33, column: 1, scope: !313)
!320 = distinct !DISubprogram(name: "mcslock_release", scope: !13, file: !13, line: 110, type: !281, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!321 = !DILocalVariable(name: "l", arg: 1, scope: !320, file: !13, line: 110, type: !245)
!322 = !DILocation(line: 110, column: 28, scope: !320)
!323 = !DILocalVariable(name: "node", arg: 2, scope: !320, file: !13, line: 110, type: !11)
!324 = !DILocation(line: 110, column: 43, scope: !320)
!325 = !DILocalVariable(name: "next", scope: !320, file: !13, line: 112, type: !11)
!326 = !DILocation(line: 112, column: 17, scope: !320)
!327 = !DILocation(line: 114, column: 30, scope: !328)
!328 = distinct !DILexicalBlock(scope: !320, file: !13, line: 114, column: 9)
!329 = !DILocation(line: 114, column: 36, scope: !328)
!330 = !DILocation(line: 114, column: 9, scope: !328)
!331 = !DILocation(line: 114, column: 42, scope: !328)
!332 = !DILocation(line: 114, column: 9, scope: !320)
!333 = !DILocation(line: 115, column: 54, scope: !334)
!334 = distinct !DILexicalBlock(scope: !328, file: !13, line: 114, column: 51)
!335 = !DILocation(line: 115, column: 57, scope: !334)
!336 = !DILocation(line: 115, column: 63, scope: !334)
!337 = !DILocation(line: 115, column: 30, scope: !334)
!338 = !DILocation(line: 115, column: 14, scope: !334)
!339 = !DILocation(line: 116, column: 13, scope: !340)
!340 = distinct !DILexicalBlock(scope: !334, file: !13, line: 116, column: 13)
!341 = !DILocation(line: 116, column: 21, scope: !340)
!342 = !DILocation(line: 116, column: 18, scope: !340)
!343 = !DILocation(line: 116, column: 13, scope: !334)
!344 = !DILocation(line: 117, column: 13, scope: !345)
!345 = distinct !DILexicalBlock(scope: !340, file: !13, line: 116, column: 27)
!346 = !DILocation(line: 119, column: 35, scope: !334)
!347 = !DILocation(line: 119, column: 41, scope: !334)
!348 = !DILocation(line: 119, column: 9, scope: !334)
!349 = !DILocation(line: 120, column: 5, scope: !334)
!350 = !DILocation(line: 121, column: 47, scope: !320)
!351 = !DILocation(line: 121, column: 53, scope: !320)
!352 = !DILocation(line: 121, column: 26, scope: !320)
!353 = !DILocation(line: 121, column: 10, scope: !320)
!354 = !DILocation(line: 122, column: 26, scope: !320)
!355 = !DILocation(line: 122, column: 32, scope: !320)
!356 = !DILocation(line: 122, column: 5, scope: !320)
!357 = !DILocation(line: 123, column: 1, scope: !320)
!358 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !359, file: !359, line: 326, type: !360, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!359 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!360 = !DISubroutineType(types: !361)
!361 = !{null, !362, !5}
!362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!363 = !DILocalVariable(name: "a", arg: 1, scope: !358, file: !359, line: 326, type: !362)
!364 = !DILocation(line: 326, column: 36, scope: !358)
!365 = !DILocalVariable(name: "v", arg: 2, scope: !358, file: !359, line: 326, type: !5)
!366 = !DILocation(line: 326, column: 45, scope: !358)
!367 = !DILocation(line: 330, column: 32, scope: !358)
!368 = !DILocation(line: 330, column: 44, scope: !358)
!369 = !DILocation(line: 330, column: 47, scope: !358)
!370 = !DILocation(line: 328, column: 5, scope: !358)
!371 = !{i64 402421}
!372 = !DILocation(line: 332, column: 1, scope: !358)
!373 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !359, file: !359, line: 242, type: !374, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!374 = !DISubroutineType(types: !375)
!375 = !{null, !376, !27}
!376 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!377 = !DILocalVariable(name: "a", arg: 1, scope: !373, file: !359, line: 242, type: !376)
!378 = !DILocation(line: 242, column: 34, scope: !373)
!379 = !DILocalVariable(name: "v", arg: 2, scope: !373, file: !359, line: 242, type: !27)
!380 = !DILocation(line: 242, column: 47, scope: !373)
!381 = !DILocation(line: 246, column: 32, scope: !373)
!382 = !DILocation(line: 246, column: 44, scope: !373)
!383 = !DILocation(line: 246, column: 47, scope: !373)
!384 = !DILocation(line: 244, column: 5, scope: !373)
!385 = !{i64 399632}
!386 = !DILocation(line: 248, column: 1, scope: !373)
!387 = distinct !DISubprogram(name: "vatomicptr_cmpxchg", scope: !388, file: !388, line: 487, type: !389, scopeLine: 488, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!388 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!389 = !DISubroutineType(types: !390)
!390 = !{!5, !362, !5, !5}
!391 = !DILocalVariable(name: "a", arg: 1, scope: !387, file: !388, line: 487, type: !362)
!392 = !DILocation(line: 487, column: 34, scope: !387)
!393 = !DILocalVariable(name: "e", arg: 2, scope: !387, file: !388, line: 487, type: !5)
!394 = !DILocation(line: 487, column: 43, scope: !387)
!395 = !DILocalVariable(name: "v", arg: 3, scope: !387, file: !388, line: 487, type: !5)
!396 = !DILocation(line: 487, column: 52, scope: !387)
!397 = !DILocalVariable(name: "oldv", scope: !387, file: !388, line: 489, type: !5)
!398 = !DILocation(line: 489, column: 11, scope: !387)
!399 = !DILocalVariable(name: "tmp", scope: !387, file: !388, line: 490, type: !27)
!400 = !DILocation(line: 490, column: 15, scope: !387)
!401 = !DILocation(line: 501, column: 22, scope: !387)
!402 = !DILocation(line: 501, column: 36, scope: !387)
!403 = !DILocation(line: 501, column: 48, scope: !387)
!404 = !DILocation(line: 501, column: 51, scope: !387)
!405 = !DILocation(line: 491, column: 5, scope: !387)
!406 = !{i64 465542, i64 465576, i64 465591, i64 465624, i64 465658, i64 465678, i64 465721, i64 465750}
!407 = !DILocation(line: 503, column: 12, scope: !387)
!408 = !DILocation(line: 503, column: 5, scope: !387)
!409 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !388, file: !388, line: 199, type: !410, scopeLine: 200, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!410 = !DISubroutineType(types: !411)
!411 = !{!5, !362, !5}
!412 = !DILocalVariable(name: "a", arg: 1, scope: !409, file: !388, line: 199, type: !362)
!413 = !DILocation(line: 199, column: 31, scope: !409)
!414 = !DILocalVariable(name: "v", arg: 2, scope: !409, file: !388, line: 199, type: !5)
!415 = !DILocation(line: 199, column: 40, scope: !409)
!416 = !DILocalVariable(name: "oldv", scope: !409, file: !388, line: 201, type: !5)
!417 = !DILocation(line: 201, column: 11, scope: !409)
!418 = !DILocalVariable(name: "tmp", scope: !409, file: !388, line: 202, type: !27)
!419 = !DILocation(line: 202, column: 15, scope: !409)
!420 = !DILocation(line: 210, column: 22, scope: !409)
!421 = !DILocation(line: 210, column: 34, scope: !409)
!422 = !DILocation(line: 210, column: 37, scope: !409)
!423 = !DILocation(line: 203, column: 5, scope: !409)
!424 = !{i64 456737, i64 456771, i64 456786, i64 456819, i64 456862}
!425 = !DILocation(line: 212, column: 12, scope: !409)
!426 = !DILocation(line: 212, column: 5, scope: !409)
!427 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !359, file: !359, line: 312, type: !360, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!428 = !DILocalVariable(name: "a", arg: 1, scope: !427, file: !359, line: 312, type: !362)
!429 = !DILocation(line: 312, column: 36, scope: !427)
!430 = !DILocalVariable(name: "v", arg: 2, scope: !427, file: !359, line: 312, type: !5)
!431 = !DILocation(line: 312, column: 45, scope: !427)
!432 = !DILocation(line: 316, column: 32, scope: !427)
!433 = !DILocation(line: 316, column: 44, scope: !427)
!434 = !DILocation(line: 316, column: 47, scope: !427)
!435 = !DILocation(line: 314, column: 5, scope: !427)
!436 = !{i64 401950}
!437 = !DILocation(line: 318, column: 1, scope: !427)
!438 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !359, file: !359, line: 620, type: !439, scopeLine: 621, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!439 = !DISubroutineType(types: !440)
!440 = !{!27, !441, !27}
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !442, size: 64)
!442 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!443 = !DILocalVariable(name: "a", arg: 1, scope: !438, file: !359, line: 620, type: !441)
!444 = !DILocation(line: 620, column: 43, scope: !438)
!445 = !DILocalVariable(name: "v", arg: 2, scope: !438, file: !359, line: 620, type: !27)
!446 = !DILocation(line: 620, column: 56, scope: !438)
!447 = !DILocalVariable(name: "val", scope: !438, file: !359, line: 622, type: !27)
!448 = !DILocation(line: 622, column: 15, scope: !438)
!449 = !DILocation(line: 636, column: 21, scope: !438)
!450 = !DILocation(line: 636, column: 33, scope: !438)
!451 = !DILocation(line: 636, column: 36, scope: !438)
!452 = !DILocation(line: 623, column: 5, scope: !438)
!453 = !{i64 410129, i64 410161, i64 410194, i64 410214, i64 410231, i64 410252, i64 410267, i64 410283, i64 410315, i64 410349, i64 410369}
!454 = !DILocation(line: 638, column: 12, scope: !438)
!455 = !DILocation(line: 638, column: 5, scope: !438)
!456 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !359, file: !359, line: 198, type: !457, scopeLine: 199, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!457 = !DISubroutineType(types: !458)
!458 = !{!5, !459}
!459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !460, size: 64)
!460 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!461 = !DILocalVariable(name: "a", arg: 1, scope: !456, file: !359, line: 198, type: !459)
!462 = !DILocation(line: 198, column: 41, scope: !456)
!463 = !DILocalVariable(name: "val", scope: !456, file: !359, line: 200, type: !5)
!464 = !DILocation(line: 200, column: 11, scope: !456)
!465 = !DILocation(line: 203, column: 32, scope: !456)
!466 = !DILocation(line: 203, column: 35, scope: !456)
!467 = !DILocation(line: 201, column: 5, scope: !456)
!468 = !{i64 398220}
!469 = !DILocation(line: 205, column: 12, scope: !456)
!470 = !DILocation(line: 205, column: 5, scope: !456)
!471 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !388, file: !388, line: 537, type: !389, scopeLine: 538, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!472 = !DILocalVariable(name: "a", arg: 1, scope: !471, file: !388, line: 537, type: !362)
!473 = !DILocation(line: 537, column: 38, scope: !471)
!474 = !DILocalVariable(name: "e", arg: 2, scope: !471, file: !388, line: 537, type: !5)
!475 = !DILocation(line: 537, column: 47, scope: !471)
!476 = !DILocalVariable(name: "v", arg: 3, scope: !471, file: !388, line: 537, type: !5)
!477 = !DILocation(line: 537, column: 56, scope: !471)
!478 = !DILocalVariable(name: "oldv", scope: !471, file: !388, line: 539, type: !5)
!479 = !DILocation(line: 539, column: 11, scope: !471)
!480 = !DILocalVariable(name: "tmp", scope: !471, file: !388, line: 540, type: !27)
!481 = !DILocation(line: 540, column: 15, scope: !471)
!482 = !DILocation(line: 551, column: 22, scope: !471)
!483 = !DILocation(line: 551, column: 36, scope: !471)
!484 = !DILocation(line: 551, column: 48, scope: !471)
!485 = !DILocation(line: 551, column: 51, scope: !471)
!486 = !DILocation(line: 541, column: 5, scope: !471)
!487 = !{i64 467075, i64 467109, i64 467124, i64 467156, i64 467190, i64 467210, i64 467253, i64 467282}
!488 = !DILocation(line: 553, column: 12, scope: !471)
!489 = !DILocation(line: 553, column: 5, scope: !471)
!490 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !359, file: !359, line: 2160, type: !491, scopeLine: 2161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!491 = !DISubroutineType(types: !492)
!492 = !{!5, !459, !5}
!493 = !DILocalVariable(name: "a", arg: 1, scope: !490, file: !359, line: 2160, type: !459)
!494 = !DILocation(line: 2160, column: 46, scope: !490)
!495 = !DILocalVariable(name: "v", arg: 2, scope: !490, file: !359, line: 2160, type: !5)
!496 = !DILocation(line: 2160, column: 55, scope: !490)
!497 = !DILocalVariable(name: "val", scope: !490, file: !359, line: 2162, type: !5)
!498 = !DILocation(line: 2162, column: 11, scope: !490)
!499 = !DILocation(line: 2176, column: 21, scope: !490)
!500 = !DILocation(line: 2176, column: 33, scope: !490)
!501 = !DILocation(line: 2176, column: 36, scope: !490)
!502 = !DILocation(line: 2163, column: 5, scope: !490)
!503 = !{i64 450199, i64 450230, i64 450263, i64 450283, i64 450300, i64 450321, i64 450336, i64 450352, i64 450383, i64 450417, i64 450437}
!504 = !DILocation(line: 2178, column: 12, scope: !490)
!505 = !DILocation(line: 2178, column: 5, scope: !490)
!506 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !359, file: !359, line: 182, type: !457, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!507 = !DILocalVariable(name: "a", arg: 1, scope: !506, file: !359, line: 182, type: !459)
!508 = !DILocation(line: 182, column: 41, scope: !506)
!509 = !DILocalVariable(name: "val", scope: !506, file: !359, line: 184, type: !5)
!510 = !DILocation(line: 184, column: 11, scope: !506)
!511 = !DILocation(line: 187, column: 32, scope: !506)
!512 = !DILocation(line: 187, column: 35, scope: !506)
!513 = !DILocation(line: 185, column: 5, scope: !506)
!514 = !{i64 397720}
!515 = !DILocation(line: 189, column: 12, scope: !506)
!516 = !DILocation(line: 189, column: 5, scope: !506)
!517 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !359, file: !359, line: 228, type: !374, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!518 = !DILocalVariable(name: "a", arg: 1, scope: !517, file: !359, line: 228, type: !376)
!519 = !DILocation(line: 228, column: 34, scope: !517)
!520 = !DILocalVariable(name: "v", arg: 2, scope: !517, file: !359, line: 228, type: !27)
!521 = !DILocation(line: 228, column: 47, scope: !517)
!522 = !DILocation(line: 232, column: 32, scope: !517)
!523 = !DILocation(line: 232, column: 44, scope: !517)
!524 = !DILocation(line: 232, column: 47, scope: !517)
!525 = !DILocation(line: 230, column: 5, scope: !517)
!526 = !{i64 399162}
!527 = !DILocation(line: 234, column: 1, scope: !517)
