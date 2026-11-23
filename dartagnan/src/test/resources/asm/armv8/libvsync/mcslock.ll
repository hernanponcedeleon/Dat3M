; ModuleID = '/opt/libvsync/test/spinlock/mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/mcslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.mcslock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !67
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !34
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !50
@lock = dso_local global %struct.mcslock_s zeroinitializer, align 8, !dbg !55
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 8, !dbg !62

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
  %4 = load i8, ptr %2, align 1, !dbg !272
  %5 = trunc i8 %4 to i1, !dbg !272
  %6 = zext i1 %5 to i32, !dbg !272
  call void @__VERIFIER_assume(i32 noundef %6), !dbg !273
  ret void, !dbg !274
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !275 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !278, !DIExpression(), !279)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !280, !DIExpression(), !281)
    #dbg_declare(ptr %5, !282, !DIExpression(), !283)
  %6 = load ptr, ptr %4, align 8, !dbg !284
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !285
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !286
  %8 = load ptr, ptr %4, align 8, !dbg !287
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !288
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !289
  %10 = load ptr, ptr %3, align 8, !dbg !290
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !291
  %12 = load ptr, ptr %4, align 8, !dbg !292
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !293
  store ptr %13, ptr %5, align 8, !dbg !294
  %14 = load ptr, ptr %5, align 8, !dbg !295
  %15 = icmp ne ptr %14, null, !dbg !295
  br i1 %15, label %16, label %23, !dbg !297

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 8, !dbg !298
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !300
  %19 = load ptr, ptr %4, align 8, !dbg !301
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !302
  %20 = load ptr, ptr %4, align 8, !dbg !303
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !304
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !305
  br label %23, !dbg !306

23:                                               ; preds = %16, %2
  ret void, !dbg !307
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !308 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !309, !DIExpression(), !310)
  %3 = load i32, ptr %2, align 4, !dbg !311
  %4 = zext i32 %3 to i64, !dbg !312
  %5 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %4, !dbg !312
  call void @mcslock_release(ptr noundef @lock, ptr noundef %5), !dbg !313
  ret void, !dbg !314
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !315 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !316, !DIExpression(), !317)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !318, !DIExpression(), !319)
    #dbg_declare(ptr %5, !320, !DIExpression(), !321)
  %6 = load ptr, ptr %4, align 8, !dbg !322
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !324
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !325
  %9 = icmp eq ptr %8, null, !dbg !326
  br i1 %9, label %10, label %23, !dbg !327

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 8, !dbg !328
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !330
  %13 = load ptr, ptr %4, align 8, !dbg !331
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !332
  store ptr %14, ptr %5, align 8, !dbg !333
  %15 = load ptr, ptr %5, align 8, !dbg !334
  %16 = load ptr, ptr %4, align 8, !dbg !336
  %17 = icmp eq ptr %15, %16, !dbg !337
  br i1 %17, label %18, label %19, !dbg !338

18:                                               ; preds = %10
  br label %29, !dbg !339

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 8, !dbg !341
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !342
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !343
  br label %23, !dbg !344

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 8, !dbg !345
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !346
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !347
  store ptr %26, ptr %5, align 8, !dbg !348
  %27 = load ptr, ptr %5, align 8, !dbg !349
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !350
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !351
  br label %29, !dbg !352

29:                                               ; preds = %23, %18
  ret void, !dbg !352
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !353 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !358, !DIExpression(), !359)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !360, !DIExpression(), !361)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !362, !srcloc !363
  %6 = load ptr, ptr %3, align 8, !dbg !364
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !365
  %8 = load ptr, ptr %4, align 8, !dbg !366
  store ptr %8, ptr %5, align 8, !dbg !367
  %9 = load i64, ptr %5, align 8, !dbg !367
  store atomic i64 %9, ptr %7 monotonic, align 8, !dbg !367
  call void asm sideeffect "", "~{memory}"() #5, !dbg !368, !srcloc !369
  ret void, !dbg !370
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !371 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !375, !DIExpression(), !376)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !377, !DIExpression(), !378)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !379, !srcloc !380
  %6 = load ptr, ptr %3, align 8, !dbg !381
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !382
  %8 = load i32, ptr %4, align 4, !dbg !383
  store i32 %8, ptr %5, align 4, !dbg !384
  %9 = load i32, ptr %5, align 4, !dbg !384
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !384
  call void asm sideeffect "", "~{memory}"() #5, !dbg !385, !srcloc !386
  ret void, !dbg !387
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !388 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !391, !DIExpression(), !392)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !393, !DIExpression(), !394)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !395, !DIExpression(), !396)
    #dbg_declare(ptr %7, !397, !DIExpression(), !398)
  %10 = load ptr, ptr %5, align 8, !dbg !399
  store ptr %10, ptr %7, align 8, !dbg !398
  call void asm sideeffect "", "~{memory}"() #5, !dbg !400, !srcloc !401
  %11 = load ptr, ptr %4, align 8, !dbg !402
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !403
  %13 = load ptr, ptr %6, align 8, !dbg !404
  store ptr %13, ptr %8, align 8, !dbg !405
  %14 = load i64, ptr %7, align 8, !dbg !405
  %15 = load i64, ptr %8, align 8, !dbg !405
  %16 = cmpxchg ptr %12, i64 %14, i64 %15 seq_cst seq_cst, align 8, !dbg !405
  %17 = extractvalue { i64, i1 } %16, 0, !dbg !405
  %18 = extractvalue { i64, i1 } %16, 1, !dbg !405
  br i1 %18, label %20, label %19, !dbg !405

19:                                               ; preds = %3
  store i64 %17, ptr %7, align 8, !dbg !405
  br label %20, !dbg !405

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !405
  store i8 %21, ptr %9, align 1, !dbg !405
  %22 = load i8, ptr %9, align 1, !dbg !405
  %23 = trunc i8 %22 to i1, !dbg !405
  call void asm sideeffect "", "~{memory}"() #5, !dbg !406, !srcloc !407
  %24 = load ptr, ptr %7, align 8, !dbg !408
  ret ptr %24, !dbg !409
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !410 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !413, !DIExpression(), !414)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !415, !DIExpression(), !416)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !417, !srcloc !418
    #dbg_declare(ptr %5, !419, !DIExpression(), !420)
  %8 = load ptr, ptr %3, align 8, !dbg !421
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !422
  %10 = load ptr, ptr %4, align 8, !dbg !423
  store ptr %10, ptr %6, align 8, !dbg !424
  %11 = load i64, ptr %6, align 8, !dbg !424
  %12 = atomicrmw xchg ptr %9, i64 %11 seq_cst, align 8, !dbg !424
  store i64 %12, ptr %7, align 8, !dbg !424
  %13 = load ptr, ptr %7, align 8, !dbg !424
  store ptr %13, ptr %5, align 8, !dbg !420
  call void asm sideeffect "", "~{memory}"() #5, !dbg !425, !srcloc !426
  %14 = load ptr, ptr %5, align 8, !dbg !427
  ret ptr %14, !dbg !428
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !429 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !430, !DIExpression(), !431)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !432, !DIExpression(), !433)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !434, !srcloc !435
  %6 = load ptr, ptr %3, align 8, !dbg !436
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !437
  %8 = load ptr, ptr %4, align 8, !dbg !438
  store ptr %8, ptr %5, align 8, !dbg !439
  %9 = load i64, ptr %5, align 8, !dbg !439
  store atomic i64 %9, ptr %7 release, align 8, !dbg !439
  call void asm sideeffect "", "~{memory}"() #5, !dbg !440, !srcloc !441
  ret void, !dbg !442
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !443 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !449, !DIExpression(), !450)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !451, !DIExpression(), !452)
    #dbg_declare(ptr %5, !453, !DIExpression(), !454)
  %8 = load i32, ptr %4, align 4, !dbg !455
  store i32 %8, ptr %5, align 4, !dbg !454
    #dbg_declare(ptr %6, !456, !DIExpression(), !457)
  store i32 0, ptr %6, align 4, !dbg !457
    #dbg_declare(ptr %7, !458, !DIExpression(), !460)
  store i32 0, ptr %7, align 4, !dbg !460
  br label %9, !dbg !460

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 8, !dbg !461
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !461
  store i32 %11, ptr %6, align 4, !dbg !461
  %12 = load i32, ptr %4, align 4, !dbg !461
  %13 = icmp ne i32 %11, %12, !dbg !461
  %14 = zext i1 %13 to i32, !dbg !461
  store i32 %14, ptr %7, align 4, !dbg !461
  %15 = load i32, ptr %7, align 4, !dbg !461
  %16 = icmp ne i32 %15, 0, !dbg !460
  br i1 %16, label %17, label %21, !dbg !460

17:                                               ; preds = %9
  br label %18, !dbg !463

18:                                               ; preds = %17
  br label %19, !dbg !465

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !467
  store i32 %20, ptr %5, align 4, !dbg !468
  br label %9, !dbg !461, !llvm.loop !469

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !471
  ret i32 %22, !dbg !472
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !473 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !476, !DIExpression(), !477)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !478, !srcloc !479
    #dbg_declare(ptr %3, !480, !DIExpression(), !481)
  %5 = load ptr, ptr %2, align 8, !dbg !482
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !483
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !484
  store i32 %7, ptr %4, align 4, !dbg !484
  %8 = load i32, ptr %4, align 4, !dbg !484
  store i32 %8, ptr %3, align 4, !dbg !481
  call void asm sideeffect "", "~{memory}"() #5, !dbg !485, !srcloc !486
  %9 = load i32, ptr %3, align 4, !dbg !487
  ret i32 %9, !dbg !488
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !489 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !494, !DIExpression(), !495)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !496, !srcloc !497
    #dbg_declare(ptr %3, !498, !DIExpression(), !499)
  %5 = load ptr, ptr %2, align 8, !dbg !500
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !501
  %7 = load atomic i64, ptr %6 monotonic, align 8, !dbg !502
  store i64 %7, ptr %4, align 8, !dbg !502
  %8 = load ptr, ptr %4, align 8, !dbg !502
  store ptr %8, ptr %3, align 8, !dbg !499
  call void asm sideeffect "", "~{memory}"() #5, !dbg !503, !srcloc !504
  %9 = load ptr, ptr %3, align 8, !dbg !505
  ret ptr %9, !dbg !506
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !507 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !508, !DIExpression(), !509)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !510, !DIExpression(), !511)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !512, !DIExpression(), !513)
    #dbg_declare(ptr %7, !514, !DIExpression(), !515)
  %10 = load ptr, ptr %5, align 8, !dbg !516
  store ptr %10, ptr %7, align 8, !dbg !515
  call void asm sideeffect "", "~{memory}"() #5, !dbg !517, !srcloc !518
  %11 = load ptr, ptr %4, align 8, !dbg !519
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !520
  %13 = load ptr, ptr %6, align 8, !dbg !521
  store ptr %13, ptr %8, align 8, !dbg !522
  %14 = load i64, ptr %7, align 8, !dbg !522
  %15 = load i64, ptr %8, align 8, !dbg !522
  %16 = cmpxchg ptr %12, i64 %14, i64 %15 release monotonic, align 8, !dbg !522
  %17 = extractvalue { i64, i1 } %16, 0, !dbg !522
  %18 = extractvalue { i64, i1 } %16, 1, !dbg !522
  br i1 %18, label %20, label %19, !dbg !522

19:                                               ; preds = %3
  store i64 %17, ptr %7, align 8, !dbg !522
  br label %20, !dbg !522

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !522
  store i8 %21, ptr %9, align 1, !dbg !522
  %22 = load i8, ptr %9, align 1, !dbg !522
  %23 = trunc i8 %22 to i1, !dbg !522
  call void asm sideeffect "", "~{memory}"() #5, !dbg !523, !srcloc !524
  %24 = load ptr, ptr %7, align 8, !dbg !525
  ret ptr %24, !dbg !526
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !527 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !530, !DIExpression(), !531)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !532, !DIExpression(), !533)
    #dbg_declare(ptr %5, !534, !DIExpression(), !535)
  store ptr null, ptr %5, align 8, !dbg !535
    #dbg_declare(ptr %6, !536, !DIExpression(), !538)
  store i32 0, ptr %6, align 4, !dbg !538
  br label %7, !dbg !538

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 8, !dbg !539
  %9 = call ptr @vatomicptr_read_rlx(ptr noundef %8), !dbg !539
  store ptr %9, ptr %5, align 8, !dbg !539
  %10 = load ptr, ptr %5, align 8, !dbg !539
  %11 = load ptr, ptr %4, align 8, !dbg !539
  %12 = icmp eq ptr %10, %11, !dbg !539
  %13 = zext i1 %12 to i32, !dbg !539
  store i32 %13, ptr %6, align 4, !dbg !539
  %14 = load i32, ptr %6, align 4, !dbg !539
  %15 = icmp ne i32 %14, 0, !dbg !538
  br i1 %15, label %16, label %19, !dbg !538

16:                                               ; preds = %7
  br label %17, !dbg !541

17:                                               ; preds = %16
  br label %18, !dbg !543

18:                                               ; preds = %17
  br label %7, !dbg !539, !llvm.loop !545

19:                                               ; preds = %7
  %20 = load ptr, ptr %5, align 8, !dbg !547
  ret ptr %20, !dbg !548
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !549 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !550, !DIExpression(), !551)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !552, !srcloc !553
    #dbg_declare(ptr %3, !554, !DIExpression(), !555)
  %5 = load ptr, ptr %2, align 8, !dbg !556
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !557
  %7 = load atomic i64, ptr %6 acquire, align 8, !dbg !558
  store i64 %7, ptr %4, align 8, !dbg !558
  %8 = load ptr, ptr %4, align 8, !dbg !558
  store ptr %8, ptr %3, align 8, !dbg !555
  call void asm sideeffect "", "~{memory}"() #5, !dbg !559, !srcloc !560
  %9 = load ptr, ptr %3, align 8, !dbg !561
  ret ptr %9, !dbg !562
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !563 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !564, !DIExpression(), !565)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !566, !DIExpression(), !567)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !568, !srcloc !569
  %6 = load ptr, ptr %3, align 8, !dbg !570
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !571
  %8 = load i32, ptr %4, align 4, !dbg !572
  store i32 %8, ptr %5, align 4, !dbg !573
  %9 = load i32, ptr %5, align 4, !dbg !573
  store atomic i32 %9, ptr %7 release, align 4, !dbg !573
  call void asm sideeffect "", "~{memory}"() #5, !dbg !574, !srcloc !575
  ret void, !dbg !576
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
!4 = !{!5, !6, !11, !27}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcs_node_t", file: !13, line: 35, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9d99c35ff9bf408394d7b0e7228e6dd0")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcs_node_s", file: !13, line: 32, size: 128, elements: !15)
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
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !13, line: 38, size: 64, elements: !60)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !59, file: !13, line: 39, baseType: !17, size: 64, align: 64)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !57, line: 12, type: !64, isLocal: false, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 384, elements: !65)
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
!266 = distinct !DISubprogram(name: "verification_assume", scope: !267, file: !267, line: 113, type: !268, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!267 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!268 = !DISubroutineType(types: !269)
!269 = !{null, !228}
!270 = !DILocalVariable(name: "cond", arg: 1, scope: !266, file: !267, line: 113, type: !228)
!271 = !DILocation(line: 113, column: 29, scope: !266)
!272 = !DILocation(line: 115, column: 23, scope: !266)
!273 = !DILocation(line: 115, column: 5, scope: !266)
!274 = !DILocation(line: 116, column: 1, scope: !266)
!275 = distinct !DISubprogram(name: "mcslock_acquire", scope: !13, file: !13, line: 89, type: !276, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!276 = !DISubroutineType(types: !277)
!277 = !{null, !245, !11}
!278 = !DILocalVariable(name: "l", arg: 1, scope: !275, file: !13, line: 89, type: !245)
!279 = !DILocation(line: 89, column: 28, scope: !275)
!280 = !DILocalVariable(name: "node", arg: 2, scope: !275, file: !13, line: 89, type: !11)
!281 = !DILocation(line: 89, column: 43, scope: !275)
!282 = !DILocalVariable(name: "pred", scope: !275, file: !13, line: 91, type: !11)
!283 = !DILocation(line: 91, column: 17, scope: !275)
!284 = !DILocation(line: 93, column: 27, scope: !275)
!285 = !DILocation(line: 93, column: 33, scope: !275)
!286 = !DILocation(line: 93, column: 5, scope: !275)
!287 = !DILocation(line: 94, column: 26, scope: !275)
!288 = !DILocation(line: 94, column: 32, scope: !275)
!289 = !DILocation(line: 94, column: 5, scope: !275)
!290 = !DILocation(line: 96, column: 43, scope: !275)
!291 = !DILocation(line: 96, column: 46, scope: !275)
!292 = !DILocation(line: 96, column: 52, scope: !275)
!293 = !DILocation(line: 96, column: 26, scope: !275)
!294 = !DILocation(line: 96, column: 10, scope: !275)
!295 = !DILocation(line: 97, column: 9, scope: !296)
!296 = distinct !DILexicalBlock(scope: !275, file: !13, line: 97, column: 9)
!297 = !DILocation(line: 97, column: 9, scope: !275)
!298 = !DILocation(line: 98, column: 31, scope: !299)
!299 = distinct !DILexicalBlock(scope: !296, file: !13, line: 97, column: 15)
!300 = !DILocation(line: 98, column: 37, scope: !299)
!301 = !DILocation(line: 98, column: 43, scope: !299)
!302 = !DILocation(line: 98, column: 9, scope: !299)
!303 = !DILocation(line: 99, column: 33, scope: !299)
!304 = !DILocation(line: 99, column: 39, scope: !299)
!305 = !DILocation(line: 99, column: 9, scope: !299)
!306 = !DILocation(line: 100, column: 5, scope: !299)
!307 = !DILocation(line: 101, column: 1, scope: !275)
!308 = distinct !DISubprogram(name: "release", scope: !57, file: !57, line: 30, type: !218, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!309 = !DILocalVariable(name: "tid", arg: 1, scope: !308, file: !57, line: 30, type: !27)
!310 = !DILocation(line: 30, column: 19, scope: !308)
!311 = !DILocation(line: 32, column: 35, scope: !308)
!312 = !DILocation(line: 32, column: 29, scope: !308)
!313 = !DILocation(line: 32, column: 5, scope: !308)
!314 = !DILocation(line: 33, column: 1, scope: !308)
!315 = distinct !DISubprogram(name: "mcslock_release", scope: !13, file: !13, line: 110, type: !276, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!316 = !DILocalVariable(name: "l", arg: 1, scope: !315, file: !13, line: 110, type: !245)
!317 = !DILocation(line: 110, column: 28, scope: !315)
!318 = !DILocalVariable(name: "node", arg: 2, scope: !315, file: !13, line: 110, type: !11)
!319 = !DILocation(line: 110, column: 43, scope: !315)
!320 = !DILocalVariable(name: "next", scope: !315, file: !13, line: 112, type: !11)
!321 = !DILocation(line: 112, column: 17, scope: !315)
!322 = !DILocation(line: 114, column: 30, scope: !323)
!323 = distinct !DILexicalBlock(scope: !315, file: !13, line: 114, column: 9)
!324 = !DILocation(line: 114, column: 36, scope: !323)
!325 = !DILocation(line: 114, column: 9, scope: !323)
!326 = !DILocation(line: 114, column: 42, scope: !323)
!327 = !DILocation(line: 114, column: 9, scope: !315)
!328 = !DILocation(line: 115, column: 54, scope: !329)
!329 = distinct !DILexicalBlock(scope: !323, file: !13, line: 114, column: 51)
!330 = !DILocation(line: 115, column: 57, scope: !329)
!331 = !DILocation(line: 115, column: 63, scope: !329)
!332 = !DILocation(line: 115, column: 30, scope: !329)
!333 = !DILocation(line: 115, column: 14, scope: !329)
!334 = !DILocation(line: 116, column: 13, scope: !335)
!335 = distinct !DILexicalBlock(scope: !329, file: !13, line: 116, column: 13)
!336 = !DILocation(line: 116, column: 21, scope: !335)
!337 = !DILocation(line: 116, column: 18, scope: !335)
!338 = !DILocation(line: 116, column: 13, scope: !329)
!339 = !DILocation(line: 117, column: 13, scope: !340)
!340 = distinct !DILexicalBlock(scope: !335, file: !13, line: 116, column: 27)
!341 = !DILocation(line: 119, column: 35, scope: !329)
!342 = !DILocation(line: 119, column: 41, scope: !329)
!343 = !DILocation(line: 119, column: 9, scope: !329)
!344 = !DILocation(line: 120, column: 5, scope: !329)
!345 = !DILocation(line: 121, column: 47, scope: !315)
!346 = !DILocation(line: 121, column: 53, scope: !315)
!347 = !DILocation(line: 121, column: 26, scope: !315)
!348 = !DILocation(line: 121, column: 10, scope: !315)
!349 = !DILocation(line: 122, column: 26, scope: !315)
!350 = !DILocation(line: 122, column: 32, scope: !315)
!351 = !DILocation(line: 122, column: 5, scope: !315)
!352 = !DILocation(line: 123, column: 1, scope: !315)
!353 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !354, file: !354, line: 558, type: !355, scopeLine: 559, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!354 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!355 = !DISubroutineType(types: !356)
!356 = !{null, !357, !5}
!357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!358 = !DILocalVariable(name: "a", arg: 1, scope: !353, file: !354, line: 558, type: !357)
!359 = !DILocation(line: 558, column: 36, scope: !353)
!360 = !DILocalVariable(name: "v", arg: 2, scope: !353, file: !354, line: 558, type: !5)
!361 = !DILocation(line: 558, column: 45, scope: !353)
!362 = !DILocation(line: 560, column: 5, scope: !353)
!363 = !{i64 2147949503}
!364 = !DILocation(line: 561, column: 23, scope: !353)
!365 = !DILocation(line: 561, column: 26, scope: !353)
!366 = !DILocation(line: 561, column: 30, scope: !353)
!367 = !DILocation(line: 561, column: 5, scope: !353)
!368 = !DILocation(line: 562, column: 5, scope: !353)
!369 = !{i64 2147949543}
!370 = !DILocation(line: 563, column: 1, scope: !353)
!371 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !354, file: !354, line: 441, type: !372, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !374, !27}
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!375 = !DILocalVariable(name: "a", arg: 1, scope: !371, file: !354, line: 441, type: !374)
!376 = !DILocation(line: 441, column: 34, scope: !371)
!377 = !DILocalVariable(name: "v", arg: 2, scope: !371, file: !354, line: 441, type: !27)
!378 = !DILocation(line: 441, column: 47, scope: !371)
!379 = !DILocation(line: 443, column: 5, scope: !371)
!380 = !{i64 2147948801}
!381 = !DILocation(line: 444, column: 23, scope: !371)
!382 = !DILocation(line: 444, column: 26, scope: !371)
!383 = !DILocation(line: 444, column: 30, scope: !371)
!384 = !DILocation(line: 444, column: 5, scope: !371)
!385 = !DILocation(line: 445, column: 5, scope: !371)
!386 = !{i64 2147948841}
!387 = !DILocation(line: 446, column: 1, scope: !371)
!388 = distinct !DISubprogram(name: "vatomicptr_cmpxchg", scope: !354, file: !354, line: 1259, type: !389, scopeLine: 1260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!389 = !DISubroutineType(types: !390)
!390 = !{!5, !357, !5, !5}
!391 = !DILocalVariable(name: "a", arg: 1, scope: !388, file: !354, line: 1259, type: !357)
!392 = !DILocation(line: 1259, column: 34, scope: !388)
!393 = !DILocalVariable(name: "e", arg: 2, scope: !388, file: !354, line: 1259, type: !5)
!394 = !DILocation(line: 1259, column: 43, scope: !388)
!395 = !DILocalVariable(name: "v", arg: 3, scope: !388, file: !354, line: 1259, type: !5)
!396 = !DILocation(line: 1259, column: 52, scope: !388)
!397 = !DILocalVariable(name: "exp", scope: !388, file: !354, line: 1261, type: !5)
!398 = !DILocation(line: 1261, column: 11, scope: !388)
!399 = !DILocation(line: 1261, column: 25, scope: !388)
!400 = !DILocation(line: 1262, column: 5, scope: !388)
!401 = !{i64 2147953053}
!402 = !DILocation(line: 1263, column: 34, scope: !388)
!403 = !DILocation(line: 1263, column: 37, scope: !388)
!404 = !DILocation(line: 1263, column: 55, scope: !388)
!405 = !DILocation(line: 1263, column: 5, scope: !388)
!406 = !DILocation(line: 1265, column: 5, scope: !388)
!407 = !{i64 2147953095}
!408 = !DILocation(line: 1266, column: 12, scope: !388)
!409 = !DILocation(line: 1266, column: 5, scope: !388)
!410 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !354, file: !354, line: 875, type: !411, scopeLine: 876, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!411 = !DISubroutineType(types: !412)
!412 = !{!5, !357, !5}
!413 = !DILocalVariable(name: "a", arg: 1, scope: !410, file: !354, line: 875, type: !357)
!414 = !DILocation(line: 875, column: 31, scope: !410)
!415 = !DILocalVariable(name: "v", arg: 2, scope: !410, file: !354, line: 875, type: !5)
!416 = !DILocation(line: 875, column: 40, scope: !410)
!417 = !DILocation(line: 877, column: 5, scope: !410)
!418 = !{i64 2147951141}
!419 = !DILocalVariable(name: "tmp", scope: !410, file: !354, line: 878, type: !5)
!420 = !DILocation(line: 878, column: 11, scope: !410)
!421 = !DILocation(line: 879, column: 38, scope: !410)
!422 = !DILocation(line: 879, column: 41, scope: !410)
!423 = !DILocation(line: 879, column: 53, scope: !410)
!424 = !DILocation(line: 879, column: 17, scope: !410)
!425 = !DILocation(line: 880, column: 5, scope: !410)
!426 = !{i64 2147951181}
!427 = !DILocation(line: 881, column: 12, scope: !410)
!428 = !DILocation(line: 881, column: 5, scope: !410)
!429 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !354, file: !354, line: 545, type: !355, scopeLine: 546, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!430 = !DILocalVariable(name: "a", arg: 1, scope: !429, file: !354, line: 545, type: !357)
!431 = !DILocation(line: 545, column: 36, scope: !429)
!432 = !DILocalVariable(name: "v", arg: 2, scope: !429, file: !354, line: 545, type: !5)
!433 = !DILocation(line: 545, column: 45, scope: !429)
!434 = !DILocation(line: 547, column: 5, scope: !429)
!435 = !{i64 2147949425}
!436 = !DILocation(line: 548, column: 23, scope: !429)
!437 = !DILocation(line: 548, column: 26, scope: !429)
!438 = !DILocation(line: 548, column: 30, scope: !429)
!439 = !DILocation(line: 548, column: 5, scope: !429)
!440 = !DILocation(line: 549, column: 5, scope: !429)
!441 = !{i64 2147949465}
!442 = !DILocation(line: 550, column: 1, scope: !429)
!443 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !444, file: !444, line: 4390, type: !445, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!444 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!445 = !DISubroutineType(types: !446)
!446 = !{!27, !447, !27}
!447 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !448, size: 64)
!448 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!449 = !DILocalVariable(name: "a", arg: 1, scope: !443, file: !444, line: 4390, type: !447)
!450 = !DILocation(line: 4390, column: 43, scope: !443)
!451 = !DILocalVariable(name: "c", arg: 2, scope: !443, file: !444, line: 4390, type: !27)
!452 = !DILocation(line: 4390, column: 56, scope: !443)
!453 = !DILocalVariable(name: "ret", scope: !443, file: !444, line: 4392, type: !27)
!454 = !DILocation(line: 4392, column: 15, scope: !443)
!455 = !DILocation(line: 4392, column: 21, scope: !443)
!456 = !DILocalVariable(name: "o", scope: !443, file: !444, line: 4393, type: !27)
!457 = !DILocation(line: 4393, column: 15, scope: !443)
!458 = !DILocalVariable(name: "tmp", scope: !459, file: !444, line: 4394, type: !102)
!459 = distinct !DILexicalBlock(scope: !443, file: !444, line: 4394, column: 5)
!460 = !DILocation(line: 4394, column: 5, scope: !459)
!461 = !DILocation(line: 4394, column: 5, scope: !462)
!462 = distinct !DILexicalBlock(scope: !459, file: !444, line: 4394, column: 5)
!463 = !DILocation(line: 4395, column: 9, scope: !464)
!464 = distinct !DILexicalBlock(scope: !462, file: !444, line: 4394, column: 52)
!465 = !DILocation(line: 4395, column: 9, scope: !466)
!466 = distinct !DILexicalBlock(scope: !464, file: !444, line: 4395, column: 9)
!467 = !DILocation(line: 4396, column: 15, scope: !464)
!468 = !DILocation(line: 4396, column: 13, scope: !464)
!469 = distinct !{!469, !460, !470, !129}
!470 = !DILocation(line: 4397, column: 5, scope: !459)
!471 = !DILocation(line: 4398, column: 12, scope: !443)
!472 = !DILocation(line: 4398, column: 5, scope: !443)
!473 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !354, file: !354, line: 179, type: !474, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!474 = !DISubroutineType(types: !475)
!475 = !{!27, !447}
!476 = !DILocalVariable(name: "a", arg: 1, scope: !473, file: !354, line: 179, type: !447)
!477 = !DILocation(line: 179, column: 39, scope: !473)
!478 = !DILocation(line: 181, column: 5, scope: !473)
!479 = !{i64 2147947319}
!480 = !DILocalVariable(name: "tmp", scope: !473, file: !354, line: 182, type: !27)
!481 = !DILocation(line: 182, column: 15, scope: !473)
!482 = !DILocation(line: 182, column: 49, scope: !473)
!483 = !DILocation(line: 182, column: 52, scope: !473)
!484 = !DILocation(line: 182, column: 32, scope: !473)
!485 = !DILocation(line: 183, column: 5, scope: !473)
!486 = !{i64 2147947359}
!487 = !DILocation(line: 184, column: 12, scope: !473)
!488 = !DILocation(line: 184, column: 5, scope: !473)
!489 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !354, file: !354, line: 319, type: !490, scopeLine: 320, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!490 = !DISubroutineType(types: !491)
!491 = !{!5, !492}
!492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !493, size: 64)
!493 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!494 = !DILocalVariable(name: "a", arg: 1, scope: !489, file: !354, line: 319, type: !492)
!495 = !DILocation(line: 319, column: 41, scope: !489)
!496 = !DILocation(line: 321, column: 5, scope: !489)
!497 = !{i64 2147948099}
!498 = !DILocalVariable(name: "tmp", scope: !489, file: !354, line: 322, type: !5)
!499 = !DILocation(line: 322, column: 11, scope: !489)
!500 = !DILocation(line: 322, column: 42, scope: !489)
!501 = !DILocation(line: 322, column: 45, scope: !489)
!502 = !DILocation(line: 322, column: 25, scope: !489)
!503 = !DILocation(line: 323, column: 5, scope: !489)
!504 = !{i64 2147948139}
!505 = !DILocation(line: 324, column: 12, scope: !489)
!506 = !DILocation(line: 324, column: 5, scope: !489)
!507 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !354, file: !354, line: 1291, type: !389, scopeLine: 1292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!508 = !DILocalVariable(name: "a", arg: 1, scope: !507, file: !354, line: 1291, type: !357)
!509 = !DILocation(line: 1291, column: 38, scope: !507)
!510 = !DILocalVariable(name: "e", arg: 2, scope: !507, file: !354, line: 1291, type: !5)
!511 = !DILocation(line: 1291, column: 47, scope: !507)
!512 = !DILocalVariable(name: "v", arg: 3, scope: !507, file: !354, line: 1291, type: !5)
!513 = !DILocation(line: 1291, column: 56, scope: !507)
!514 = !DILocalVariable(name: "exp", scope: !507, file: !354, line: 1293, type: !5)
!515 = !DILocation(line: 1293, column: 11, scope: !507)
!516 = !DILocation(line: 1293, column: 25, scope: !507)
!517 = !DILocation(line: 1294, column: 5, scope: !507)
!518 = !{i64 2147953213}
!519 = !DILocation(line: 1295, column: 34, scope: !507)
!520 = !DILocation(line: 1295, column: 37, scope: !507)
!521 = !DILocation(line: 1295, column: 55, scope: !507)
!522 = !DILocation(line: 1295, column: 5, scope: !507)
!523 = !DILocation(line: 1297, column: 5, scope: !507)
!524 = !{i64 2147953255}
!525 = !DILocation(line: 1298, column: 12, scope: !507)
!526 = !DILocation(line: 1298, column: 5, scope: !507)
!527 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !444, file: !444, line: 4358, type: !528, scopeLine: 4359, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!528 = !DISubroutineType(types: !529)
!529 = !{!5, !492, !5}
!530 = !DILocalVariable(name: "a", arg: 1, scope: !527, file: !444, line: 4358, type: !492)
!531 = !DILocation(line: 4358, column: 46, scope: !527)
!532 = !DILocalVariable(name: "c", arg: 2, scope: !527, file: !444, line: 4358, type: !5)
!533 = !DILocation(line: 4358, column: 55, scope: !527)
!534 = !DILocalVariable(name: "cur", scope: !527, file: !444, line: 4360, type: !5)
!535 = !DILocation(line: 4360, column: 11, scope: !527)
!536 = !DILocalVariable(name: "tmp", scope: !537, file: !444, line: 4361, type: !102)
!537 = distinct !DILexicalBlock(scope: !527, file: !444, line: 4361, column: 5)
!538 = !DILocation(line: 4361, column: 5, scope: !537)
!539 = !DILocation(line: 4361, column: 5, scope: !540)
!540 = distinct !DILexicalBlock(scope: !537, file: !444, line: 4361, column: 5)
!541 = !DILocation(line: 4362, column: 9, scope: !542)
!542 = distinct !DILexicalBlock(scope: !540, file: !444, line: 4361, column: 60)
!543 = !DILocation(line: 4362, column: 9, scope: !544)
!544 = distinct !DILexicalBlock(scope: !542, file: !444, line: 4362, column: 9)
!545 = distinct !{!545, !538, !546, !129}
!546 = !DILocation(line: 4363, column: 5, scope: !537)
!547 = !DILocation(line: 4364, column: 12, scope: !527)
!548 = !DILocation(line: 4364, column: 5, scope: !527)
!549 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !354, file: !354, line: 305, type: !490, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!550 = !DILocalVariable(name: "a", arg: 1, scope: !549, file: !354, line: 305, type: !492)
!551 = !DILocation(line: 305, column: 41, scope: !549)
!552 = !DILocation(line: 307, column: 5, scope: !549)
!553 = !{i64 2147948021}
!554 = !DILocalVariable(name: "tmp", scope: !549, file: !354, line: 308, type: !5)
!555 = !DILocation(line: 308, column: 11, scope: !549)
!556 = !DILocation(line: 308, column: 42, scope: !549)
!557 = !DILocation(line: 308, column: 45, scope: !549)
!558 = !DILocation(line: 308, column: 25, scope: !549)
!559 = !DILocation(line: 309, column: 5, scope: !549)
!560 = !{i64 2147948061}
!561 = !DILocation(line: 310, column: 12, scope: !549)
!562 = !DILocation(line: 310, column: 5, scope: !549)
!563 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !354, file: !354, line: 428, type: !372, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!564 = !DILocalVariable(name: "a", arg: 1, scope: !563, file: !354, line: 428, type: !374)
!565 = !DILocation(line: 428, column: 34, scope: !563)
!566 = !DILocalVariable(name: "v", arg: 2, scope: !563, file: !354, line: 428, type: !27)
!567 = !DILocation(line: 428, column: 47, scope: !563)
!568 = !DILocation(line: 430, column: 5, scope: !563)
!569 = !{i64 2147948723}
!570 = !DILocation(line: 431, column: 23, scope: !563)
!571 = !DILocation(line: 431, column: 26, scope: !563)
!572 = !DILocation(line: 431, column: 30, scope: !563)
!573 = !DILocation(line: 431, column: 5, scope: !563)
!574 = !DILocation(line: 432, column: 5, scope: !563)
!575 = !{i64 2147948763}
!576 = !DILocation(line: 433, column: 1, scope: !563)
