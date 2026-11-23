; ModuleID = '/opt/libvsync/test/spinlock/clhlock.c'
source_filename = "/opt/libvsync/test/spinlock/clhlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.clhlock_s = type { %struct.vatomicptr_s, %struct.clh_qnode_s }
%struct.vatomicptr_s = type { ptr }
%struct.clh_qnode_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }
%struct.clh_node_s = type { ptr, ptr, %struct.clh_qnode_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !74
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !28
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !35
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !40
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !44
@lock = dso_local global %struct.clhlock_s zeroinitializer, align 4, !dbg !49
@node = dso_local global [3 x %struct.clh_node_s] zeroinitializer, align 4, !dbg !63
@initial = dso_local global %struct.clh_qnode_s zeroinitializer, align 4, !dbg !61

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !84 {
  ret void, !dbg !87
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !88 {
  ret void, !dbg !89
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !90 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !91
  %2 = add i32 %1, 1, !dbg !91
  store i32 %2, ptr @g_cs_x, align 4, !dbg !91
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !92
  %4 = add i32 %3, 1, !dbg !92
  store i32 %4, ptr @g_cs_y, align 4, !dbg !92
  ret void, !dbg !93
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !94 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !95
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !95
  %3 = icmp eq i32 %1, %2, !dbg !95
  br i1 %3, label %4, label %5, !dbg !98

4:                                                ; preds = %0
  br label %6, !dbg !98

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !95
  unreachable, !dbg !95

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !99
  %8 = icmp eq i32 %7, 4, !dbg !99
  br i1 %8, label %9, label %10, !dbg !102

9:                                                ; preds = %6
  br label %11, !dbg !102

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !99
  unreachable, !dbg !99

11:                                               ; preds = %9
  ret void, !dbg !103
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !104 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !109, !DIExpression(), !114)
  call void @init(), !dbg !115
    #dbg_declare(ptr %3, !116, !DIExpression(), !118)
  store i32 0, ptr %3, align 4, !dbg !118
  br label %5, !dbg !119

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !120
  %7 = icmp ult i32 %6, 3, !dbg !122
  br i1 %7, label %8, label %17, !dbg !123

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !124
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !126
  %11 = load i32, ptr %3, align 4, !dbg !127
  %12 = inttoptr i32 %11 to ptr, !dbg !128
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !129
  br label %14, !dbg !130

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !131
  %16 = add i32 %15, 1, !dbg !131
  store i32 %16, ptr %3, align 4, !dbg !131
  br label %5, !dbg !132, !llvm.loop !133

17:                                               ; preds = %5
  call void @post(), !dbg !136
    #dbg_declare(ptr %4, !137, !DIExpression(), !139)
  store i32 0, ptr %4, align 4, !dbg !139
  br label %18, !dbg !140

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !141
  %20 = icmp ult i32 %19, 3, !dbg !143
  br i1 %20, label %21, label %29, !dbg !144

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !145
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !147
  %24 = load i32, ptr %23, align 4, !dbg !147
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !148
  br label %26, !dbg !149

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !150
  %28 = add i32 %27, 1, !dbg !150
  store i32 %28, ptr %4, align 4, !dbg !150
  br label %18, !dbg !151, !llvm.loop !152

29:                                               ; preds = %18
  call void @check(), !dbg !154
  call void @fini(), !dbg !155
  ret i32 0, !dbg !156
}

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !157 {
  %1 = alloca i32, align 4
  call void @clhlock_init(ptr noundef @lock), !dbg !158
    #dbg_declare(ptr %1, !159, !DIExpression(), !161)
  store i32 0, ptr %1, align 4, !dbg !161
  br label %2, !dbg !162

2:                                                ; preds = %8, %0
  %3 = load i32, ptr %1, align 4, !dbg !163
  %4 = icmp slt i32 %3, 3, !dbg !165
  br i1 %4, label %5, label %11, !dbg !166

5:                                                ; preds = %2
  %6 = load i32, ptr %1, align 4, !dbg !167
  %7 = getelementptr inbounds [3 x %struct.clh_node_s], ptr @node, i32 0, i32 %6, !dbg !169
  call void @clhlock_node_init(ptr noundef %7), !dbg !170
  br label %8, !dbg !171

8:                                                ; preds = %5
  %9 = load i32, ptr %1, align 4, !dbg !172
  %10 = add nsw i32 %9, 1, !dbg !172
  store i32 %10, ptr %1, align 4, !dbg !172
  br label %2, !dbg !173, !llvm.loop !174

11:                                               ; preds = %2
  ret void, !dbg !176
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !177 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !180, !DIExpression(), !181)
    #dbg_declare(ptr %3, !182, !DIExpression(), !183)
  %7 = load ptr, ptr %2, align 4, !dbg !184
  %8 = ptrtoint ptr %7 to i32, !dbg !185
  store i32 %8, ptr %3, align 4, !dbg !183
    #dbg_declare(ptr %4, !186, !DIExpression(), !188)
  store i32 0, ptr %4, align 4, !dbg !188
  br label %9, !dbg !189

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !190
  %11 = icmp eq i32 %10, 0, !dbg !192
  br i1 %11, label %21, label %12, !dbg !193

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !194
  %14 = icmp eq i32 %13, 1, !dbg !194
  br i1 %14, label %15, label %19, !dbg !194

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !194
  %17 = add i32 %16, 1, !dbg !194
  %18 = icmp ult i32 %17, 2, !dbg !194
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !195
  br label %21, !dbg !193

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !196

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !197, !DIExpression(), !200)
  store i32 0, ptr %5, align 4, !dbg !200
  br label %24, !dbg !201

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !202
  %26 = icmp eq i32 %25, 0, !dbg !204
  br i1 %26, label %36, label %27, !dbg !205

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !206
  %29 = icmp eq i32 %28, 1, !dbg !206
  br i1 %29, label %30, label %34, !dbg !206

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !206
  %32 = add i32 %31, 1, !dbg !206
  %33 = icmp ult i32 %32, 1, !dbg !206
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !207
  br label %36, !dbg !205

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !208

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !209
  call void @acquire(i32 noundef %39), !dbg !211
  call void @cs(), !dbg !212
  br label %40, !dbg !213

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !214
  %42 = add nsw i32 %41, 1, !dbg !214
  store i32 %42, ptr %5, align 4, !dbg !214
  br label %24, !dbg !215, !llvm.loop !216

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !218, !DIExpression(), !220)
  store i32 0, ptr %6, align 4, !dbg !220
  br label %44, !dbg !221

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !222
  %46 = icmp eq i32 %45, 0, !dbg !224
  br i1 %46, label %56, label %47, !dbg !225

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !226
  %49 = icmp eq i32 %48, 1, !dbg !226
  br i1 %49, label %50, label %54, !dbg !226

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !226
  %52 = add i32 %51, 1, !dbg !226
  %53 = icmp ult i32 %52, 1, !dbg !226
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !227
  br label %56, !dbg !225

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !228

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !229
  call void @release(i32 noundef %59), !dbg !231
  br label %60, !dbg !232

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !233
  %62 = add nsw i32 %61, 1, !dbg !233
  store i32 %62, ptr %6, align 4, !dbg !233
  br label %44, !dbg !234, !llvm.loop !235

63:                                               ; preds = %56
  br label %64, !dbg !237

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !238
  %66 = add nsw i32 %65, 1, !dbg !238
  store i32 %66, ptr %4, align 4, !dbg !238
  br label %9, !dbg !239, !llvm.loop !240

67:                                               ; preds = %21
  ret ptr null, !dbg !242
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_init(ptr noundef %0) #0 !dbg !243 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !247, !DIExpression(), !248)
  %3 = load ptr, ptr %2, align 4, !dbg !249
  %4 = getelementptr inbounds %struct.clhlock_s, ptr %3, i32 0, i32 1, !dbg !250
  %5 = getelementptr inbounds %struct.clh_qnode_s, ptr %4, i32 0, i32 0, !dbg !251
  call void @vatomic32_init(ptr noundef %5, i32 noundef 0), !dbg !252
  %6 = load ptr, ptr %2, align 4, !dbg !253
  %7 = getelementptr inbounds %struct.clhlock_s, ptr %6, i32 0, i32 0, !dbg !254
  %8 = load ptr, ptr %2, align 4, !dbg !255
  %9 = getelementptr inbounds %struct.clhlock_s, ptr %8, i32 0, i32 1, !dbg !256
  call void @vatomicptr_init(ptr noundef %7, ptr noundef %9), !dbg !257
  ret void, !dbg !258
}

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_node_init(ptr noundef %0) #0 !dbg !259 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !263, !DIExpression(), !264)
  %3 = load ptr, ptr %2, align 4, !dbg !265
  %4 = getelementptr inbounds %struct.clh_node_s, ptr %3, i32 0, i32 2, !dbg !266
  %5 = getelementptr inbounds %struct.clh_qnode_s, ptr %4, i32 0, i32 0, !dbg !267
  call void @vatomic32_init(ptr noundef %5, i32 noundef 0), !dbg !268
  %6 = load ptr, ptr %2, align 4, !dbg !269
  %7 = getelementptr inbounds %struct.clh_node_s, ptr %6, i32 0, i32 2, !dbg !270
  %8 = load ptr, ptr %2, align 4, !dbg !271
  %9 = getelementptr inbounds %struct.clh_node_s, ptr %8, i32 0, i32 1, !dbg !272
  store ptr %7, ptr %9, align 4, !dbg !273
  %10 = load ptr, ptr %2, align 4, !dbg !274
  %11 = getelementptr inbounds %struct.clh_node_s, ptr %10, i32 0, i32 0, !dbg !275
  store ptr null, ptr %11, align 4, !dbg !276
  ret void, !dbg !277
}

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !278 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !281, !DIExpression(), !282)
  %3 = load i32, ptr %2, align 4, !dbg !283
  %4 = getelementptr inbounds [3 x %struct.clh_node_s], ptr @node, i32 0, i32 %3, !dbg !284
  call void @clhlock_acquire(ptr noundef @lock, ptr noundef %4), !dbg !285
  ret void, !dbg !286
}

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !287 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !290, !DIExpression(), !291)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !292, !DIExpression(), !293)
  %5 = load ptr, ptr %4, align 4, !dbg !294
  %6 = getelementptr inbounds %struct.clh_node_s, ptr %5, i32 0, i32 1, !dbg !295
  %7 = load ptr, ptr %6, align 4, !dbg !295
  %8 = getelementptr inbounds %struct.clh_qnode_s, ptr %7, i32 0, i32 0, !dbg !296
  call void @vatomic32_write_rlx(ptr noundef %8, i32 noundef 1), !dbg !297
  %9 = load ptr, ptr %3, align 4, !dbg !298
  %10 = getelementptr inbounds %struct.clhlock_s, ptr %9, i32 0, i32 0, !dbg !299
  %11 = load ptr, ptr %4, align 4, !dbg !300
  %12 = getelementptr inbounds %struct.clh_node_s, ptr %11, i32 0, i32 1, !dbg !301
  %13 = load ptr, ptr %12, align 4, !dbg !301
  %14 = call ptr @vatomicptr_xchg(ptr noundef %10, ptr noundef %13), !dbg !302
  %15 = load ptr, ptr %4, align 4, !dbg !303
  %16 = getelementptr inbounds %struct.clh_node_s, ptr %15, i32 0, i32 0, !dbg !304
  store ptr %14, ptr %16, align 4, !dbg !305
  %17 = load ptr, ptr %4, align 4, !dbg !306
  %18 = getelementptr inbounds %struct.clh_node_s, ptr %17, i32 0, i32 0, !dbg !307
  %19 = load ptr, ptr %18, align 4, !dbg !307
  %20 = getelementptr inbounds %struct.clh_qnode_s, ptr %19, i32 0, i32 0, !dbg !308
  %21 = call i32 @vatomic32_await_eq_acq(ptr noundef %20, i32 noundef 0), !dbg !309
  ret void, !dbg !310
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !311 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !312, !DIExpression(), !313)
  %3 = load i32, ptr %2, align 4, !dbg !314
  %4 = getelementptr inbounds [3 x %struct.clh_node_s], ptr @node, i32 0, i32 %3, !dbg !315
  call void @clhlock_release(ptr noundef @lock, ptr noundef %4), !dbg !316
  ret void, !dbg !317
}

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !318 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !319, !DIExpression(), !320)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !321, !DIExpression(), !322)
  %5 = load ptr, ptr %4, align 4, !dbg !323
  %6 = getelementptr inbounds %struct.clh_node_s, ptr %5, i32 0, i32 1, !dbg !324
  %7 = load ptr, ptr %6, align 4, !dbg !324
  %8 = getelementptr inbounds %struct.clh_qnode_s, ptr %7, i32 0, i32 0, !dbg !325
  call void @vatomic32_write_rel(ptr noundef %8, i32 noundef 0), !dbg !326
  %9 = load ptr, ptr %4, align 4, !dbg !327
  %10 = getelementptr inbounds %struct.clh_node_s, ptr %9, i32 0, i32 0, !dbg !328
  %11 = load ptr, ptr %10, align 4, !dbg !328
  %12 = load ptr, ptr %4, align 4, !dbg !329
  %13 = getelementptr inbounds %struct.clh_node_s, ptr %12, i32 0, i32 1, !dbg !330
  store ptr %11, ptr %13, align 4, !dbg !331
  br label %14, !dbg !332

14:                                               ; preds = %2
  br label %15, !dbg !333

15:                                               ; preds = %14
  %16 = load ptr, ptr %3, align 4, !dbg !335
  br label %17, !dbg !335

17:                                               ; preds = %15
  br label %18, !dbg !337

18:                                               ; preds = %17
  br label %19, !dbg !335

19:                                               ; preds = %18
  br label %20, !dbg !333

20:                                               ; preds = %19
  ret void, !dbg !339
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !340 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !345, !DIExpression(), !346)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !347, !DIExpression(), !348)
  %5 = load ptr, ptr %3, align 4, !dbg !349
  %6 = load i32, ptr %4, align 4, !dbg !350
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !351
  ret void, !dbg !352
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_init(ptr noundef %0, ptr noundef %1) #0 !dbg !353 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !357, !DIExpression(), !358)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !359, !DIExpression(), !360)
  %5 = load ptr, ptr %3, align 4, !dbg !361
  %6 = load ptr, ptr %4, align 4, !dbg !362
  call void @vatomicptr_write(ptr noundef %5, ptr noundef %6), !dbg !363
  ret void, !dbg !364
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !365 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !367, !DIExpression(), !368)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !369, !DIExpression(), !370)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !371, !srcloc !372
  %6 = load ptr, ptr %3, align 4, !dbg !373
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !374
  %8 = load i32, ptr %4, align 4, !dbg !375
  store i32 %8, ptr %5, align 4, !dbg !376
  %9 = load i32, ptr %5, align 4, !dbg !376
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !376
  call void asm sideeffect "", "~{memory}"() #5, !dbg !377, !srcloc !378
  ret void, !dbg !379
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write(ptr noundef %0, ptr noundef %1) #0 !dbg !380 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !381, !DIExpression(), !382)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !383, !DIExpression(), !384)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !385, !srcloc !386
  %6 = load ptr, ptr %3, align 4, !dbg !387
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !388
  %8 = load ptr, ptr %4, align 4, !dbg !389
  store ptr %8, ptr %5, align 4, !dbg !390
  %9 = load i32, ptr %5, align 4, !dbg !390
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !390
  call void asm sideeffect "", "~{memory}"() #5, !dbg !391, !srcloc !392
  ret void, !dbg !393
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !394 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !395, !DIExpression(), !396)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !397, !DIExpression(), !398)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !399, !srcloc !400
  %6 = load ptr, ptr %3, align 4, !dbg !401
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !402
  %8 = load i32, ptr %4, align 4, !dbg !403
  store i32 %8, ptr %5, align 4, !dbg !404
  %9 = load i32, ptr %5, align 4, !dbg !404
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !404
  call void asm sideeffect "", "~{memory}"() #5, !dbg !405, !srcloc !406
  ret void, !dbg !407
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !408 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !411, !DIExpression(), !412)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !413, !DIExpression(), !414)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !415, !srcloc !416
    #dbg_declare(ptr %5, !417, !DIExpression(), !418)
  %8 = load ptr, ptr %3, align 4, !dbg !419
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !420
  %10 = load ptr, ptr %4, align 4, !dbg !421
  store ptr %10, ptr %6, align 4, !dbg !422
  %11 = load i32, ptr %6, align 4, !dbg !422
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !422
  store i32 %12, ptr %7, align 4, !dbg !422
  %13 = load ptr, ptr %7, align 4, !dbg !422
  store ptr %13, ptr %5, align 4, !dbg !418
  call void asm sideeffect "", "~{memory}"() #5, !dbg !423, !srcloc !424
  %14 = load ptr, ptr %5, align 4, !dbg !425
  ret ptr %14, !dbg !426
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !427 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !432, !DIExpression(), !433)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !434, !DIExpression(), !435)
    #dbg_declare(ptr %5, !436, !DIExpression(), !437)
  %8 = load i32, ptr %4, align 4, !dbg !438
  store i32 %8, ptr %5, align 4, !dbg !437
    #dbg_declare(ptr %6, !439, !DIExpression(), !440)
  store i32 0, ptr %6, align 4, !dbg !440
    #dbg_declare(ptr %7, !441, !DIExpression(), !443)
  store i32 0, ptr %7, align 4, !dbg !443
  br label %9, !dbg !443

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !444
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !444
  store i32 %11, ptr %6, align 4, !dbg !444
  %12 = load i32, ptr %4, align 4, !dbg !444
  %13 = icmp ne i32 %11, %12, !dbg !444
  %14 = zext i1 %13 to i32, !dbg !444
  store i32 %14, ptr %7, align 4, !dbg !444
  %15 = load i32, ptr %7, align 4, !dbg !444
  %16 = icmp ne i32 %15, 0, !dbg !443
  br i1 %16, label %17, label %21, !dbg !443

17:                                               ; preds = %9
  br label %18, !dbg !446

18:                                               ; preds = %17
  br label %19, !dbg !448

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !450
  store i32 %20, ptr %5, align 4, !dbg !451
  br label %9, !dbg !444, !llvm.loop !452

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !454
  ret i32 %22, !dbg !455
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !456 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !459, !DIExpression(), !460)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !461, !srcloc !462
    #dbg_declare(ptr %3, !463, !DIExpression(), !464)
  %5 = load ptr, ptr %2, align 4, !dbg !465
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !466
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !467
  store i32 %7, ptr %4, align 4, !dbg !467
  %8 = load i32, ptr %4, align 4, !dbg !467
  store i32 %8, ptr %3, align 4, !dbg !464
  call void asm sideeffect "", "~{memory}"() #5, !dbg !468, !srcloc !469
  %9 = load i32, ptr %3, align 4, !dbg !470
  ret i32 %9, !dbg !471
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !472 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !473, !DIExpression(), !474)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !475, !DIExpression(), !476)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !477, !srcloc !478
  %6 = load ptr, ptr %3, align 4, !dbg !479
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !480
  %8 = load i32, ptr %4, align 4, !dbg !481
  store i32 %8, ptr %5, align 4, !dbg !482
  %9 = load i32, ptr %5, align 4, !dbg !482
  store atomic i32 %9, ptr %7 release, align 4, !dbg !482
  call void asm sideeffect "", "~{memory}"() #5, !dbg !483, !srcloc !484
  ret void, !dbg !485
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!76, !77, !78, !79, !80, !81, !82}
!llvm.ident = !{!83}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !30, line: 105, type: !22, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !27, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/clhlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "fec2065a5e39b3986d0d5cdc676313bf")
!4 = !{!5, !6, !11, !22}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "clh_qnode_t", file: !13, line: 29, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/clhlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fd09c795e1f0b7cd2fc25c355ea8864c")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "clh_qnode_s", file: !13, line: 27, size: 32, elements: !15)
!15 = !{!16}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !14, file: !13, line: 28, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 34, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !23)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !24, line: 26, baseType: !25)
!24 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !26, line: 42, baseType: !10)
!26 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!27 = !{!28, !35, !40, !44, !49, !61, !63, !0, !74}
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !30, line: 117, type: !31, isLocal: true, isDefinition: true)
!30 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 136, elements: !33)
!32 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!33 = !{!34}
!34 = !DISubrange(count: 17)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !30, line: 117, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 408, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 51)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !30, line: 117, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 136, elements: !33)
!43 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !32)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !30, line: 118, type: !46, isLocal: true, isDefinition: true)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 176, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 22)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !51, line: 13, type: !52, isLocal: false, isDefinition: true)
!51 = !DIFile(filename: "libvsync/test/spinlock/clhlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "fec2065a5e39b3986d0d5cdc676313bf")
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "clhlock_t", file: !13, line: 41, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "clhlock_s", file: !13, line: 38, size: 64, elements: !54)
!54 = !{!55, !60}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !53, file: !13, line: 39, baseType: !56, size: 32, align: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !58)
!58 = !{!59}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !57, file: !18, line: 44, baseType: !5, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "initial", scope: !53, file: !13, line: 40, baseType: !12, size: 32, offset: 32)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "initial", scope: !2, file: !51, line: 14, type: !12, isLocal: false, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "node", scope: !2, file: !51, line: 15, type: !65, isLocal: false, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 288, elements: !72)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "clh_node_t", file: !13, line: 35, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "clh_node_s", file: !13, line: 31, size: 96, elements: !68)
!68 = !{!69, !70, !71}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "pred", scope: !67, file: !13, line: 32, baseType: !11, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "qnode", scope: !67, file: !13, line: 33, baseType: !11, size: 32, offset: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "_qnode", scope: !67, file: !13, line: 34, baseType: !12, size: 32, offset: 64)
!72 = !{!73}
!73 = !DISubrange(count: 3)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !30, line: 106, type: !22, isLocal: true, isDefinition: true)
!76 = !{i32 7, !"Dwarf Version", i32 5}
!77 = !{i32 2, !"Debug Info Version", i32 3}
!78 = !{i32 1, !"wchar_size", i32 4}
!79 = !{i32 1, !"min_enum_size", i32 4}
!80 = !{i32 8, !"PIC Level", i32 2}
!81 = !{i32 7, !"PIE Level", i32 2}
!82 = !{i32 7, !"frame-pointer", i32 2}
!83 = !{!"Debian clang version 19.1.7 (3+b1)"}
!84 = distinct !DISubprogram(name: "post", scope: !30, file: !30, line: 82, type: !85, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DISubroutineType(types: !86)
!86 = !{null}
!87 = !DILocation(line: 84, column: 1, scope: !84)
!88 = distinct !DISubprogram(name: "fini", scope: !30, file: !30, line: 91, type: !85, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!89 = !DILocation(line: 93, column: 1, scope: !88)
!90 = distinct !DISubprogram(name: "cs", scope: !30, file: !30, line: 109, type: !85, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!91 = !DILocation(line: 111, column: 11, scope: !90)
!92 = !DILocation(line: 112, column: 11, scope: !90)
!93 = !DILocation(line: 113, column: 1, scope: !90)
!94 = distinct !DISubprogram(name: "check", scope: !30, file: !30, line: 115, type: !85, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!95 = !DILocation(line: 117, column: 5, scope: !96)
!96 = distinct !DILexicalBlock(scope: !97, file: !30, line: 117, column: 5)
!97 = distinct !DILexicalBlock(scope: !94, file: !30, line: 117, column: 5)
!98 = !DILocation(line: 117, column: 5, scope: !97)
!99 = !DILocation(line: 118, column: 5, scope: !100)
!100 = distinct !DILexicalBlock(scope: !101, file: !30, line: 118, column: 5)
!101 = distinct !DILexicalBlock(scope: !94, file: !30, line: 118, column: 5)
!102 = !DILocation(line: 118, column: 5, scope: !101)
!103 = !DILocation(line: 119, column: 1, scope: !94)
!104 = distinct !DISubprogram(name: "main", scope: !30, file: !30, line: 145, type: !105, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!105 = !DISubroutineType(types: !106)
!106 = !{!107}
!107 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!108 = !{}
!109 = !DILocalVariable(name: "t", scope: !104, file: !30, line: 147, type: !110)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !111, size: 96, elements: !72)
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !112, line: 27, baseType: !113)
!112 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!113 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!114 = !DILocation(line: 147, column: 15, scope: !104)
!115 = !DILocation(line: 154, column: 5, scope: !104)
!116 = !DILocalVariable(name: "i", scope: !117, file: !30, line: 156, type: !6)
!117 = distinct !DILexicalBlock(scope: !104, file: !30, line: 156, column: 5)
!118 = !DILocation(line: 156, column: 21, scope: !117)
!119 = !DILocation(line: 156, column: 10, scope: !117)
!120 = !DILocation(line: 156, column: 28, scope: !121)
!121 = distinct !DILexicalBlock(scope: !117, file: !30, line: 156, column: 5)
!122 = !DILocation(line: 156, column: 30, scope: !121)
!123 = !DILocation(line: 156, column: 5, scope: !117)
!124 = !DILocation(line: 157, column: 33, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !30, line: 156, column: 47)
!126 = !DILocation(line: 157, column: 31, scope: !125)
!127 = !DILocation(line: 157, column: 53, scope: !125)
!128 = !DILocation(line: 157, column: 45, scope: !125)
!129 = !DILocation(line: 157, column: 15, scope: !125)
!130 = !DILocation(line: 158, column: 5, scope: !125)
!131 = !DILocation(line: 156, column: 43, scope: !121)
!132 = !DILocation(line: 156, column: 5, scope: !121)
!133 = distinct !{!133, !123, !134, !135}
!134 = !DILocation(line: 158, column: 5, scope: !117)
!135 = !{!"llvm.loop.mustprogress"}
!136 = !DILocation(line: 160, column: 5, scope: !104)
!137 = !DILocalVariable(name: "i", scope: !138, file: !30, line: 162, type: !6)
!138 = distinct !DILexicalBlock(scope: !104, file: !30, line: 162, column: 5)
!139 = !DILocation(line: 162, column: 21, scope: !138)
!140 = !DILocation(line: 162, column: 10, scope: !138)
!141 = !DILocation(line: 162, column: 28, scope: !142)
!142 = distinct !DILexicalBlock(scope: !138, file: !30, line: 162, column: 5)
!143 = !DILocation(line: 162, column: 30, scope: !142)
!144 = !DILocation(line: 162, column: 5, scope: !138)
!145 = !DILocation(line: 163, column: 30, scope: !146)
!146 = distinct !DILexicalBlock(scope: !142, file: !30, line: 162, column: 47)
!147 = !DILocation(line: 163, column: 28, scope: !146)
!148 = !DILocation(line: 163, column: 15, scope: !146)
!149 = !DILocation(line: 164, column: 5, scope: !146)
!150 = !DILocation(line: 162, column: 43, scope: !142)
!151 = !DILocation(line: 162, column: 5, scope: !142)
!152 = distinct !{!152, !144, !153, !135}
!153 = !DILocation(line: 164, column: 5, scope: !138)
!154 = !DILocation(line: 171, column: 5, scope: !104)
!155 = !DILocation(line: 172, column: 5, scope: !104)
!156 = !DILocation(line: 174, column: 5, scope: !104)
!157 = distinct !DISubprogram(name: "init", scope: !51, file: !51, line: 18, type: !85, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!158 = !DILocation(line: 20, column: 5, scope: !157)
!159 = !DILocalVariable(name: "i", scope: !160, file: !51, line: 22, type: !107)
!160 = distinct !DILexicalBlock(scope: !157, file: !51, line: 22, column: 5)
!161 = !DILocation(line: 22, column: 14, scope: !160)
!162 = !DILocation(line: 22, column: 10, scope: !160)
!163 = !DILocation(line: 22, column: 21, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !51, line: 22, column: 5)
!165 = !DILocation(line: 22, column: 23, scope: !164)
!166 = !DILocation(line: 22, column: 5, scope: !160)
!167 = !DILocation(line: 23, column: 33, scope: !168)
!168 = distinct !DILexicalBlock(scope: !164, file: !51, line: 22, column: 40)
!169 = !DILocation(line: 23, column: 28, scope: !168)
!170 = !DILocation(line: 23, column: 9, scope: !168)
!171 = !DILocation(line: 24, column: 5, scope: !168)
!172 = !DILocation(line: 22, column: 36, scope: !164)
!173 = !DILocation(line: 22, column: 5, scope: !164)
!174 = distinct !{!174, !166, !175, !135}
!175 = !DILocation(line: 24, column: 5, scope: !160)
!176 = !DILocation(line: 25, column: 1, scope: !157)
!177 = distinct !DISubprogram(name: "run", scope: !30, file: !30, line: 123, type: !178, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!178 = !DISubroutineType(types: !179)
!179 = !{!5, !5}
!180 = !DILocalVariable(name: "arg", arg: 1, scope: !177, file: !30, line: 123, type: !5)
!181 = !DILocation(line: 123, column: 11, scope: !177)
!182 = !DILocalVariable(name: "tid", scope: !177, file: !30, line: 125, type: !22)
!183 = !DILocation(line: 125, column: 15, scope: !177)
!184 = !DILocation(line: 125, column: 33, scope: !177)
!185 = !DILocation(line: 125, column: 21, scope: !177)
!186 = !DILocalVariable(name: "i", scope: !187, file: !30, line: 129, type: !107)
!187 = distinct !DILexicalBlock(scope: !177, file: !30, line: 129, column: 5)
!188 = !DILocation(line: 129, column: 14, scope: !187)
!189 = !DILocation(line: 129, column: 10, scope: !187)
!190 = !DILocation(line: 129, column: 21, scope: !191)
!191 = distinct !DILexicalBlock(scope: !187, file: !30, line: 129, column: 5)
!192 = !DILocation(line: 129, column: 23, scope: !191)
!193 = !DILocation(line: 129, column: 28, scope: !191)
!194 = !DILocation(line: 129, column: 31, scope: !191)
!195 = !DILocation(line: 0, scope: !191)
!196 = !DILocation(line: 129, column: 5, scope: !187)
!197 = !DILocalVariable(name: "j", scope: !198, file: !30, line: 133, type: !107)
!198 = distinct !DILexicalBlock(scope: !199, file: !30, line: 133, column: 9)
!199 = distinct !DILexicalBlock(scope: !191, file: !30, line: 129, column: 63)
!200 = !DILocation(line: 133, column: 18, scope: !198)
!201 = !DILocation(line: 133, column: 14, scope: !198)
!202 = !DILocation(line: 133, column: 25, scope: !203)
!203 = distinct !DILexicalBlock(scope: !198, file: !30, line: 133, column: 9)
!204 = !DILocation(line: 133, column: 27, scope: !203)
!205 = !DILocation(line: 133, column: 32, scope: !203)
!206 = !DILocation(line: 133, column: 35, scope: !203)
!207 = !DILocation(line: 0, scope: !203)
!208 = !DILocation(line: 133, column: 9, scope: !198)
!209 = !DILocation(line: 134, column: 21, scope: !210)
!210 = distinct !DILexicalBlock(scope: !203, file: !30, line: 133, column: 67)
!211 = !DILocation(line: 134, column: 13, scope: !210)
!212 = !DILocation(line: 135, column: 13, scope: !210)
!213 = !DILocation(line: 136, column: 9, scope: !210)
!214 = !DILocation(line: 133, column: 63, scope: !203)
!215 = !DILocation(line: 133, column: 9, scope: !203)
!216 = distinct !{!216, !208, !217, !135}
!217 = !DILocation(line: 136, column: 9, scope: !198)
!218 = !DILocalVariable(name: "j", scope: !219, file: !30, line: 137, type: !107)
!219 = distinct !DILexicalBlock(scope: !199, file: !30, line: 137, column: 9)
!220 = !DILocation(line: 137, column: 18, scope: !219)
!221 = !DILocation(line: 137, column: 14, scope: !219)
!222 = !DILocation(line: 137, column: 25, scope: !223)
!223 = distinct !DILexicalBlock(scope: !219, file: !30, line: 137, column: 9)
!224 = !DILocation(line: 137, column: 27, scope: !223)
!225 = !DILocation(line: 137, column: 32, scope: !223)
!226 = !DILocation(line: 137, column: 35, scope: !223)
!227 = !DILocation(line: 0, scope: !223)
!228 = !DILocation(line: 137, column: 9, scope: !219)
!229 = !DILocation(line: 138, column: 21, scope: !230)
!230 = distinct !DILexicalBlock(scope: !223, file: !30, line: 137, column: 67)
!231 = !DILocation(line: 138, column: 13, scope: !230)
!232 = !DILocation(line: 139, column: 9, scope: !230)
!233 = !DILocation(line: 137, column: 63, scope: !223)
!234 = !DILocation(line: 137, column: 9, scope: !223)
!235 = distinct !{!235, !228, !236, !135}
!236 = !DILocation(line: 139, column: 9, scope: !219)
!237 = !DILocation(line: 140, column: 5, scope: !199)
!238 = !DILocation(line: 129, column: 59, scope: !191)
!239 = !DILocation(line: 129, column: 5, scope: !191)
!240 = distinct !{!240, !196, !241, !135}
!241 = !DILocation(line: 140, column: 5, scope: !187)
!242 = !DILocation(line: 141, column: 5, scope: !177)
!243 = distinct !DISubprogram(name: "clhlock_init", scope: !13, file: !13, line: 61, type: !244, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!244 = !DISubroutineType(types: !245)
!245 = !{null, !246}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!247 = !DILocalVariable(name: "lock", arg: 1, scope: !243, file: !13, line: 61, type: !246)
!248 = !DILocation(line: 61, column: 25, scope: !243)
!249 = !DILocation(line: 63, column: 21, scope: !243)
!250 = !DILocation(line: 63, column: 27, scope: !243)
!251 = !DILocation(line: 63, column: 35, scope: !243)
!252 = !DILocation(line: 63, column: 5, scope: !243)
!253 = !DILocation(line: 64, column: 22, scope: !243)
!254 = !DILocation(line: 64, column: 28, scope: !243)
!255 = !DILocation(line: 64, column: 35, scope: !243)
!256 = !DILocation(line: 64, column: 41, scope: !243)
!257 = !DILocation(line: 64, column: 5, scope: !243)
!258 = !DILocation(line: 65, column: 1, scope: !243)
!259 = distinct !DISubprogram(name: "clhlock_node_init", scope: !13, file: !13, line: 49, type: !260, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!260 = !DISubroutineType(types: !261)
!261 = !{null, !262}
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 32)
!263 = !DILocalVariable(name: "node", arg: 1, scope: !259, file: !13, line: 49, type: !262)
!264 = !DILocation(line: 49, column: 31, scope: !259)
!265 = !DILocation(line: 51, column: 21, scope: !259)
!266 = !DILocation(line: 51, column: 27, scope: !259)
!267 = !DILocation(line: 51, column: 34, scope: !259)
!268 = !DILocation(line: 51, column: 5, scope: !259)
!269 = !DILocation(line: 52, column: 20, scope: !259)
!270 = !DILocation(line: 52, column: 26, scope: !259)
!271 = !DILocation(line: 52, column: 5, scope: !259)
!272 = !DILocation(line: 52, column: 11, scope: !259)
!273 = !DILocation(line: 52, column: 17, scope: !259)
!274 = !DILocation(line: 53, column: 5, scope: !259)
!275 = !DILocation(line: 53, column: 11, scope: !259)
!276 = !DILocation(line: 53, column: 17, scope: !259)
!277 = !DILocation(line: 54, column: 1, scope: !259)
!278 = distinct !DISubprogram(name: "acquire", scope: !51, file: !51, line: 28, type: !279, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!279 = !DISubroutineType(types: !280)
!280 = !{null, !22}
!281 = !DILocalVariable(name: "tid", arg: 1, scope: !278, file: !51, line: 28, type: !22)
!282 = !DILocation(line: 28, column: 19, scope: !278)
!283 = !DILocation(line: 30, column: 34, scope: !278)
!284 = !DILocation(line: 30, column: 29, scope: !278)
!285 = !DILocation(line: 30, column: 5, scope: !278)
!286 = !DILocation(line: 31, column: 1, scope: !278)
!287 = distinct !DISubprogram(name: "clhlock_acquire", scope: !13, file: !13, line: 75, type: !288, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!288 = !DISubroutineType(types: !289)
!289 = !{null, !246, !262}
!290 = !DILocalVariable(name: "lock", arg: 1, scope: !287, file: !13, line: 75, type: !246)
!291 = !DILocation(line: 75, column: 28, scope: !287)
!292 = !DILocalVariable(name: "node", arg: 2, scope: !287, file: !13, line: 75, type: !262)
!293 = !DILocation(line: 75, column: 46, scope: !287)
!294 = !DILocation(line: 78, column: 26, scope: !287)
!295 = !DILocation(line: 78, column: 32, scope: !287)
!296 = !DILocation(line: 78, column: 39, scope: !287)
!297 = !DILocation(line: 78, column: 5, scope: !287)
!298 = !DILocation(line: 83, column: 50, scope: !287)
!299 = !DILocation(line: 83, column: 56, scope: !287)
!300 = !DILocation(line: 83, column: 62, scope: !287)
!301 = !DILocation(line: 83, column: 68, scope: !287)
!302 = !DILocation(line: 83, column: 33, scope: !287)
!303 = !DILocation(line: 83, column: 5, scope: !287)
!304 = !DILocation(line: 83, column: 11, scope: !287)
!305 = !DILocation(line: 83, column: 16, scope: !287)
!306 = !DILocation(line: 86, column: 29, scope: !287)
!307 = !DILocation(line: 86, column: 35, scope: !287)
!308 = !DILocation(line: 86, column: 41, scope: !287)
!309 = !DILocation(line: 86, column: 5, scope: !287)
!310 = !DILocation(line: 89, column: 1, scope: !287)
!311 = distinct !DISubprogram(name: "release", scope: !51, file: !51, line: 34, type: !279, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!312 = !DILocalVariable(name: "tid", arg: 1, scope: !311, file: !51, line: 34, type: !22)
!313 = !DILocation(line: 34, column: 19, scope: !311)
!314 = !DILocation(line: 36, column: 34, scope: !311)
!315 = !DILocation(line: 36, column: 29, scope: !311)
!316 = !DILocation(line: 36, column: 5, scope: !311)
!317 = !DILocation(line: 37, column: 1, scope: !311)
!318 = distinct !DISubprogram(name: "clhlock_release", scope: !13, file: !13, line: 99, type: !288, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!319 = !DILocalVariable(name: "lock", arg: 1, scope: !318, file: !13, line: 99, type: !246)
!320 = !DILocation(line: 99, column: 28, scope: !318)
!321 = !DILocalVariable(name: "node", arg: 2, scope: !318, file: !13, line: 99, type: !262)
!322 = !DILocation(line: 99, column: 46, scope: !318)
!323 = !DILocation(line: 102, column: 26, scope: !318)
!324 = !DILocation(line: 102, column: 32, scope: !318)
!325 = !DILocation(line: 102, column: 39, scope: !318)
!326 = !DILocation(line: 102, column: 5, scope: !318)
!327 = !DILocation(line: 105, column: 19, scope: !318)
!328 = !DILocation(line: 105, column: 25, scope: !318)
!329 = !DILocation(line: 105, column: 5, scope: !318)
!330 = !DILocation(line: 105, column: 11, scope: !318)
!331 = !DILocation(line: 105, column: 17, scope: !318)
!332 = !DILocation(line: 107, column: 5, scope: !318)
!333 = !DILocation(line: 107, column: 5, scope: !334)
!334 = distinct !DILexicalBlock(scope: !318, file: !13, line: 107, column: 5)
!335 = !DILocation(line: 107, column: 5, scope: !336)
!336 = distinct !DILexicalBlock(scope: !334, file: !13, line: 107, column: 5)
!337 = !DILocation(line: 107, column: 5, scope: !338)
!338 = distinct !DILexicalBlock(scope: !336, file: !13, line: 107, column: 5)
!339 = !DILocation(line: 108, column: 1, scope: !318)
!340 = distinct !DISubprogram(name: "vatomic32_init", scope: !341, file: !341, line: 4190, type: !342, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!341 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!342 = !DISubroutineType(types: !343)
!343 = !{null, !344, !22}
!344 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!345 = !DILocalVariable(name: "a", arg: 1, scope: !340, file: !341, line: 4190, type: !344)
!346 = !DILocation(line: 4190, column: 29, scope: !340)
!347 = !DILocalVariable(name: "v", arg: 2, scope: !340, file: !341, line: 4190, type: !22)
!348 = !DILocation(line: 4190, column: 42, scope: !340)
!349 = !DILocation(line: 4192, column: 21, scope: !340)
!350 = !DILocation(line: 4192, column: 24, scope: !340)
!351 = !DILocation(line: 4192, column: 5, scope: !340)
!352 = !DILocation(line: 4193, column: 1, scope: !340)
!353 = distinct !DISubprogram(name: "vatomicptr_init", scope: !341, file: !341, line: 4223, type: !354, scopeLine: 4224, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!354 = !DISubroutineType(types: !355)
!355 = !{null, !356, !5}
!356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!357 = !DILocalVariable(name: "a", arg: 1, scope: !353, file: !341, line: 4223, type: !356)
!358 = !DILocation(line: 4223, column: 31, scope: !353)
!359 = !DILocalVariable(name: "v", arg: 2, scope: !353, file: !341, line: 4223, type: !5)
!360 = !DILocation(line: 4223, column: 40, scope: !353)
!361 = !DILocation(line: 4225, column: 22, scope: !353)
!362 = !DILocation(line: 4225, column: 25, scope: !353)
!363 = !DILocation(line: 4225, column: 5, scope: !353)
!364 = !DILocation(line: 4226, column: 1, scope: !353)
!365 = distinct !DISubprogram(name: "vatomic32_write", scope: !366, file: !366, line: 415, type: !342, scopeLine: 416, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!366 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!367 = !DILocalVariable(name: "a", arg: 1, scope: !365, file: !366, line: 415, type: !344)
!368 = !DILocation(line: 415, column: 30, scope: !365)
!369 = !DILocalVariable(name: "v", arg: 2, scope: !365, file: !366, line: 415, type: !22)
!370 = !DILocation(line: 415, column: 43, scope: !365)
!371 = !DILocation(line: 417, column: 5, scope: !365)
!372 = !{i64 2147947173}
!373 = !DILocation(line: 418, column: 23, scope: !365)
!374 = !DILocation(line: 418, column: 26, scope: !365)
!375 = !DILocation(line: 418, column: 30, scope: !365)
!376 = !DILocation(line: 418, column: 5, scope: !365)
!377 = !DILocation(line: 419, column: 5, scope: !365)
!378 = !{i64 2147947213}
!379 = !DILocation(line: 420, column: 1, scope: !365)
!380 = distinct !DISubprogram(name: "vatomicptr_write", scope: !366, file: !366, line: 532, type: !354, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!381 = !DILocalVariable(name: "a", arg: 1, scope: !380, file: !366, line: 532, type: !356)
!382 = !DILocation(line: 532, column: 32, scope: !380)
!383 = !DILocalVariable(name: "v", arg: 2, scope: !380, file: !366, line: 532, type: !5)
!384 = !DILocation(line: 532, column: 41, scope: !380)
!385 = !DILocation(line: 534, column: 5, scope: !380)
!386 = !{i64 2147947875}
!387 = !DILocation(line: 535, column: 23, scope: !380)
!388 = !DILocation(line: 535, column: 26, scope: !380)
!389 = !DILocation(line: 535, column: 30, scope: !380)
!390 = !DILocation(line: 535, column: 5, scope: !380)
!391 = !DILocation(line: 536, column: 5, scope: !380)
!392 = !{i64 2147947915}
!393 = !DILocation(line: 537, column: 1, scope: !380)
!394 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !366, file: !366, line: 441, type: !342, scopeLine: 442, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!395 = !DILocalVariable(name: "a", arg: 1, scope: !394, file: !366, line: 441, type: !344)
!396 = !DILocation(line: 441, column: 34, scope: !394)
!397 = !DILocalVariable(name: "v", arg: 2, scope: !394, file: !366, line: 441, type: !22)
!398 = !DILocation(line: 441, column: 47, scope: !394)
!399 = !DILocation(line: 443, column: 5, scope: !394)
!400 = !{i64 2147947329}
!401 = !DILocation(line: 444, column: 23, scope: !394)
!402 = !DILocation(line: 444, column: 26, scope: !394)
!403 = !DILocation(line: 444, column: 30, scope: !394)
!404 = !DILocation(line: 444, column: 5, scope: !394)
!405 = !DILocation(line: 445, column: 5, scope: !394)
!406 = !{i64 2147947369}
!407 = !DILocation(line: 446, column: 1, scope: !394)
!408 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !366, file: !366, line: 875, type: !409, scopeLine: 876, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!409 = !DISubroutineType(types: !410)
!410 = !{!5, !356, !5}
!411 = !DILocalVariable(name: "a", arg: 1, scope: !408, file: !366, line: 875, type: !356)
!412 = !DILocation(line: 875, column: 31, scope: !408)
!413 = !DILocalVariable(name: "v", arg: 2, scope: !408, file: !366, line: 875, type: !5)
!414 = !DILocation(line: 875, column: 40, scope: !408)
!415 = !DILocation(line: 877, column: 5, scope: !408)
!416 = !{i64 2147949669}
!417 = !DILocalVariable(name: "tmp", scope: !408, file: !366, line: 878, type: !5)
!418 = !DILocation(line: 878, column: 11, scope: !408)
!419 = !DILocation(line: 879, column: 38, scope: !408)
!420 = !DILocation(line: 879, column: 41, scope: !408)
!421 = !DILocation(line: 879, column: 53, scope: !408)
!422 = !DILocation(line: 879, column: 17, scope: !408)
!423 = !DILocation(line: 880, column: 5, scope: !408)
!424 = !{i64 2147949709}
!425 = !DILocation(line: 881, column: 12, scope: !408)
!426 = !DILocation(line: 881, column: 5, scope: !408)
!427 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !341, file: !341, line: 4390, type: !428, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!428 = !DISubroutineType(types: !429)
!429 = !{!22, !430, !22}
!430 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !431, size: 32)
!431 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!432 = !DILocalVariable(name: "a", arg: 1, scope: !427, file: !341, line: 4390, type: !430)
!433 = !DILocation(line: 4390, column: 43, scope: !427)
!434 = !DILocalVariable(name: "c", arg: 2, scope: !427, file: !341, line: 4390, type: !22)
!435 = !DILocation(line: 4390, column: 56, scope: !427)
!436 = !DILocalVariable(name: "ret", scope: !427, file: !341, line: 4392, type: !22)
!437 = !DILocation(line: 4392, column: 15, scope: !427)
!438 = !DILocation(line: 4392, column: 21, scope: !427)
!439 = !DILocalVariable(name: "o", scope: !427, file: !341, line: 4393, type: !22)
!440 = !DILocation(line: 4393, column: 15, scope: !427)
!441 = !DILocalVariable(name: "tmp", scope: !442, file: !341, line: 4394, type: !107)
!442 = distinct !DILexicalBlock(scope: !427, file: !341, line: 4394, column: 5)
!443 = !DILocation(line: 4394, column: 5, scope: !442)
!444 = !DILocation(line: 4394, column: 5, scope: !445)
!445 = distinct !DILexicalBlock(scope: !442, file: !341, line: 4394, column: 5)
!446 = !DILocation(line: 4395, column: 9, scope: !447)
!447 = distinct !DILexicalBlock(scope: !445, file: !341, line: 4394, column: 52)
!448 = !DILocation(line: 4395, column: 9, scope: !449)
!449 = distinct !DILexicalBlock(scope: !447, file: !341, line: 4395, column: 9)
!450 = !DILocation(line: 4396, column: 15, scope: !447)
!451 = !DILocation(line: 4396, column: 13, scope: !447)
!452 = distinct !{!452, !443, !453, !135}
!453 = !DILocation(line: 4397, column: 5, scope: !442)
!454 = !DILocation(line: 4398, column: 12, scope: !427)
!455 = !DILocation(line: 4398, column: 5, scope: !427)
!456 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !366, file: !366, line: 179, type: !457, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!457 = !DISubroutineType(types: !458)
!458 = !{!22, !430}
!459 = !DILocalVariable(name: "a", arg: 1, scope: !456, file: !366, line: 179, type: !430)
!460 = !DILocation(line: 179, column: 39, scope: !456)
!461 = !DILocation(line: 181, column: 5, scope: !456)
!462 = !{i64 2147945847}
!463 = !DILocalVariable(name: "tmp", scope: !456, file: !366, line: 182, type: !22)
!464 = !DILocation(line: 182, column: 15, scope: !456)
!465 = !DILocation(line: 182, column: 49, scope: !456)
!466 = !DILocation(line: 182, column: 52, scope: !456)
!467 = !DILocation(line: 182, column: 32, scope: !456)
!468 = !DILocation(line: 183, column: 5, scope: !456)
!469 = !{i64 2147945887}
!470 = !DILocation(line: 184, column: 12, scope: !456)
!471 = !DILocation(line: 184, column: 5, scope: !456)
!472 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !366, file: !366, line: 428, type: !342, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!473 = !DILocalVariable(name: "a", arg: 1, scope: !472, file: !366, line: 428, type: !344)
!474 = !DILocation(line: 428, column: 34, scope: !472)
!475 = !DILocalVariable(name: "v", arg: 2, scope: !472, file: !366, line: 428, type: !22)
!476 = !DILocation(line: 428, column: 47, scope: !472)
!477 = !DILocation(line: 430, column: 5, scope: !472)
!478 = !{i64 2147947251}
!479 = !DILocation(line: 431, column: 23, scope: !472)
!480 = !DILocation(line: 431, column: 26, scope: !472)
!481 = !DILocation(line: 431, column: 30, scope: !472)
!482 = !DILocation(line: 431, column: 5, scope: !472)
!483 = !DILocation(line: 432, column: 5, scope: !472)
!484 = !{i64 2147947291}
!485 = !DILocation(line: 433, column: 1, scope: !472)
