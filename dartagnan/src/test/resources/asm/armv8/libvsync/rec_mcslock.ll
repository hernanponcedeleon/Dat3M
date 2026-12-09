; ModuleID = '/opt/libvsync/test/spinlock/rec_mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_mcslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.rec_mcslock_s = type { %struct.mcslock_s, %struct.vatomic32_s, i32, [120 x i8] }
%struct.mcslock_s = type { %struct.vatomicptr_s, [120 x i8] }
%struct.vatomicptr_s = type { ptr }
%struct.vatomic32_s = type { i32 }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s, [116 x i8] }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !74
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !34
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 1)\00", align 1, !dbg !50
@lock = dso_local global %struct.rec_mcslock_s { %struct.mcslock_s { %struct.vatomicptr_s zeroinitializer, [120 x i8] undef }, %struct.vatomic32_s { i32 -1 }, i32 0, [120 x i8] undef }, align 128, !dbg !55
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 128, !dbg !69
@.str.3 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !76
@.str.4 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !81
@.str.5 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_mcslock.h\00", align 1, !dbg !86
@__PRETTY_FUNCTION__.rec_mcslock_acquire = private unnamed_addr constant [67 x i8] c"void rec_mcslock_acquire(rec_mcslock_t *, vuint32_t, mcs_node_t *)\00", align 1, !dbg !88

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !101 {
  ret void, !dbg !104
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !105 {
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !107 {
  ret void, !dbg !108
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !109 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !110
  %2 = add i32 %1, 1, !dbg !110
  store i32 %2, ptr @g_cs_x, align 4, !dbg !110
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !111
  %4 = add i32 %3, 1, !dbg !111
  store i32 %4, ptr @g_cs_y, align 4, !dbg !111
  ret void, !dbg !112
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !113 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !114
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !114
  %3 = icmp eq i32 %1, %2, !dbg !114
  br i1 %3, label %4, label %5, !dbg !117

4:                                                ; preds = %0
  br label %6, !dbg !117

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !114
  unreachable, !dbg !114

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !118
  %8 = icmp eq i32 %7, 4, !dbg !118
  br i1 %8, label %9, label %10, !dbg !121

9:                                                ; preds = %6
  br label %11, !dbg !121

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !118
  unreachable, !dbg !118

11:                                               ; preds = %9
  ret void, !dbg !122
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !123 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !128, !DIExpression(), !132)
  call void @init(), !dbg !133
    #dbg_declare(ptr %3, !134, !DIExpression(), !136)
  store i64 0, ptr %3, align 8, !dbg !136
  br label %5, !dbg !137

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !138
  %7 = icmp ult i64 %6, 3, !dbg !140
  br i1 %7, label %8, label %17, !dbg !141

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !142
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !144
  %11 = load i64, ptr %3, align 8, !dbg !145
  %12 = inttoptr i64 %11 to ptr, !dbg !146
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !147
  br label %14, !dbg !148

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !149
  %16 = add i64 %15, 1, !dbg !149
  store i64 %16, ptr %3, align 8, !dbg !149
  br label %5, !dbg !150, !llvm.loop !151

17:                                               ; preds = %5
  call void @post(), !dbg !154
    #dbg_declare(ptr %4, !155, !DIExpression(), !157)
  store i64 0, ptr %4, align 8, !dbg !157
  br label %18, !dbg !158

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !159
  %20 = icmp ult i64 %19, 3, !dbg !161
  br i1 %20, label %21, label %29, !dbg !162

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !163
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !165
  %24 = load i64, ptr %23, align 8, !dbg !165
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !166
  br label %26, !dbg !167

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !168
  %28 = add i64 %27, 1, !dbg !168
  store i64 %28, ptr %4, align 8, !dbg !168
  br label %18, !dbg !169, !llvm.loop !170

29:                                               ; preds = %18
  call void @check(), !dbg !172
  call void @fini(), !dbg !173
  ret i32 0, !dbg !174
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !175 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !178, !DIExpression(), !179)
    #dbg_declare(ptr %3, !180, !DIExpression(), !181)
  %7 = load ptr, ptr %2, align 8, !dbg !182
  %8 = ptrtoint ptr %7 to i64, !dbg !183
  %9 = trunc i64 %8 to i32, !dbg !183
  store i32 %9, ptr %3, align 4, !dbg !181
    #dbg_declare(ptr %4, !184, !DIExpression(), !186)
  store i32 0, ptr %4, align 4, !dbg !186
  br label %10, !dbg !187

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !188
  %12 = icmp eq i32 %11, 0, !dbg !190
  br i1 %12, label %22, label %13, !dbg !191

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !192
  %15 = icmp eq i32 %14, 1, !dbg !192
  br i1 %15, label %16, label %20, !dbg !192

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !192
  %18 = add i32 %17, 1, !dbg !192
  %19 = icmp ult i32 %18, 1, !dbg !192
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !193
  br label %22, !dbg !191

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !194

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !195, !DIExpression(), !198)
  store i32 0, ptr %5, align 4, !dbg !198
  br label %25, !dbg !199

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !200
  %27 = icmp eq i32 %26, 0, !dbg !202
  br i1 %27, label %37, label %28, !dbg !203

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !204
  %30 = icmp eq i32 %29, 1, !dbg !204
  br i1 %30, label %31, label %35, !dbg !204

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !204
  %33 = add i32 %32, 1, !dbg !204
  %34 = icmp ult i32 %33, 2, !dbg !204
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !205
  br label %37, !dbg !203

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !206

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !207
  call void @acquire(i32 noundef %40), !dbg !209
  call void @cs(), !dbg !210
  br label %41, !dbg !211

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !212
  %43 = add nsw i32 %42, 1, !dbg !212
  store i32 %43, ptr %5, align 4, !dbg !212
  br label %25, !dbg !213, !llvm.loop !214

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !216, !DIExpression(), !218)
  store i32 0, ptr %6, align 4, !dbg !218
  br label %45, !dbg !219

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !220
  %47 = icmp eq i32 %46, 0, !dbg !222
  br i1 %47, label %57, label %48, !dbg !223

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !224
  %50 = icmp eq i32 %49, 1, !dbg !224
  br i1 %50, label %51, label %55, !dbg !224

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !224
  %53 = add i32 %52, 1, !dbg !224
  %54 = icmp ult i32 %53, 2, !dbg !224
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !225
  br label %57, !dbg !223

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !226

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !227
  call void @release(i32 noundef %60), !dbg !229
  br label %61, !dbg !230

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !231
  %63 = add nsw i32 %62, 1, !dbg !231
  store i32 %63, ptr %6, align 4, !dbg !231
  br label %45, !dbg !232, !llvm.loop !233

64:                                               ; preds = %57
  br label %65, !dbg !235

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !236
  %67 = add nsw i32 %66, 1, !dbg !236
  store i32 %67, ptr %4, align 4, !dbg !236
  br label %10, !dbg !237, !llvm.loop !238

68:                                               ; preds = %22
  ret ptr null, !dbg !240
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !241 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !244, !DIExpression(), !245)
  %3 = load i32, ptr %2, align 4, !dbg !246
  %4 = load i32, ptr %2, align 4, !dbg !247
  %5 = zext i32 %4 to i64, !dbg !248
  %6 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %5, !dbg !248
  call void @rec_mcslock_acquire(ptr noundef @lock, i32 noundef %3, ptr noundef %6), !dbg !249
  ret void, !dbg !250
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_mcslock_acquire(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 !dbg !251 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !255, !DIExpression(), !256)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !257, !DIExpression(), !256)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !258, !DIExpression(), !256)
  %7 = load i32, ptr %5, align 4, !dbg !259
  %8 = icmp ne i32 %7, -1, !dbg !259
  br i1 %8, label %9, label %11, !dbg !259

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !262

10:                                               ; preds = %9
  br label %12, !dbg !262

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 78, ptr noundef @__PRETTY_FUNCTION__.rec_mcslock_acquire) #4, !dbg !259
  unreachable, !dbg !259

12:                                               ; preds = %10
  %13 = load ptr, ptr %4, align 8, !dbg !263
  %14 = getelementptr inbounds %struct.rec_mcslock_s, ptr %13, i32 0, i32 1, !dbg !263
  %15 = call i32 @vatomic32_read_rlx(ptr noundef %14), !dbg !263
  %16 = load i32, ptr %5, align 4, !dbg !263
  %17 = icmp eq i32 %15, %16, !dbg !263
  br i1 %17, label %18, label %23, !dbg !256

18:                                               ; preds = %12
  %19 = load ptr, ptr %4, align 8, !dbg !265
  %20 = getelementptr inbounds %struct.rec_mcslock_s, ptr %19, i32 0, i32 2, !dbg !265
  %21 = load i32, ptr %20, align 4, !dbg !265
  %22 = add i32 %21, 1, !dbg !265
  store i32 %22, ptr %20, align 4, !dbg !265
  br label %30, !dbg !265

23:                                               ; preds = %12
  %24 = load ptr, ptr %4, align 8, !dbg !256
  %25 = getelementptr inbounds %struct.rec_mcslock_s, ptr %24, i32 0, i32 0, !dbg !256
  %26 = load ptr, ptr %6, align 8, !dbg !256
  call void @mcslock_acquire(ptr noundef %25, ptr noundef %26), !dbg !256
  %27 = load ptr, ptr %4, align 8, !dbg !256
  %28 = getelementptr inbounds %struct.rec_mcslock_s, ptr %27, i32 0, i32 1, !dbg !256
  %29 = load i32, ptr %5, align 4, !dbg !256
  call void @vatomic32_write_rlx(ptr noundef %28, i32 noundef %29), !dbg !256
  br label %30, !dbg !256

30:                                               ; preds = %23, %18
  ret void, !dbg !256
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !267 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !268, !DIExpression(), !269)
  %3 = load i32, ptr %2, align 4, !dbg !270
  %4 = zext i32 %3 to i64, !dbg !271
  %5 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %4, !dbg !271
  call void @rec_mcslock_release(ptr noundef @lock, ptr noundef %5), !dbg !272
  ret void, !dbg !273
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !274 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !277, !DIExpression(), !278)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !279, !DIExpression(), !278)
  %5 = load ptr, ptr %3, align 8, !dbg !280
  %6 = getelementptr inbounds %struct.rec_mcslock_s, ptr %5, i32 0, i32 2, !dbg !280
  %7 = load i32, ptr %6, align 4, !dbg !280
  %8 = icmp eq i32 %7, 0, !dbg !280
  br i1 %8, label %9, label %15, !dbg !278

9:                                                ; preds = %2
  %10 = load ptr, ptr %3, align 8, !dbg !282
  %11 = getelementptr inbounds %struct.rec_mcslock_s, ptr %10, i32 0, i32 1, !dbg !282
  call void @vatomic32_write_rlx(ptr noundef %11, i32 noundef -1), !dbg !282
  %12 = load ptr, ptr %3, align 8, !dbg !282
  %13 = getelementptr inbounds %struct.rec_mcslock_s, ptr %12, i32 0, i32 0, !dbg !282
  %14 = load ptr, ptr %4, align 8, !dbg !282
  call void @mcslock_release(ptr noundef %13, ptr noundef %14), !dbg !282
  br label %20, !dbg !282

15:                                               ; preds = %2
  %16 = load ptr, ptr %3, align 8, !dbg !284
  %17 = getelementptr inbounds %struct.rec_mcslock_s, ptr %16, i32 0, i32 2, !dbg !284
  %18 = load i32, ptr %17, align 4, !dbg !284
  %19 = add i32 %18, -1, !dbg !284
  store i32 %19, ptr %17, align 4, !dbg !284
  br label %20

20:                                               ; preds = %15, %9
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !286 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !292, !DIExpression(), !293)
    #dbg_declare(ptr %3, !294, !DIExpression(), !295)
  %4 = load ptr, ptr %2, align 8, !dbg !296
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !297
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !298, !srcloc !299
  store i32 %6, ptr %3, align 4, !dbg !298
  %7 = load i32, ptr %3, align 4, !dbg !300
  ret i32 %7, !dbg !301
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !302 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !306, !DIExpression(), !307)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !308, !DIExpression(), !309)
    #dbg_declare(ptr %5, !310, !DIExpression(), !311)
  %6 = load ptr, ptr %4, align 8, !dbg !312
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !313
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !314
  %8 = load ptr, ptr %4, align 8, !dbg !315
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !316
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !317
  %10 = load ptr, ptr %3, align 8, !dbg !318
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !319
  %12 = load ptr, ptr %4, align 8, !dbg !320
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !321
  store ptr %13, ptr %5, align 8, !dbg !322
  %14 = load ptr, ptr %5, align 8, !dbg !323
  %15 = icmp ne ptr %14, null, !dbg !323
  br i1 %15, label %16, label %23, !dbg !325

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 8, !dbg !326
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !328
  %19 = load ptr, ptr %4, align 8, !dbg !329
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !330
  %20 = load ptr, ptr %4, align 8, !dbg !331
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !332
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !333
  br label %23, !dbg !334

23:                                               ; preds = %16, %2
  ret void, !dbg !335
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !336 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !340, !DIExpression(), !341)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !342, !DIExpression(), !343)
  %5 = load i32, ptr %4, align 4, !dbg !344
  %6 = load ptr, ptr %3, align 8, !dbg !345
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !346
  call void asm sideeffect "str ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !347, !srcloc !348
  ret void, !dbg !349
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !350 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !354, !DIExpression(), !355)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !356, !DIExpression(), !357)
  %5 = load ptr, ptr %4, align 8, !dbg !358
  %6 = load ptr, ptr %3, align 8, !dbg !359
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !360
  call void asm sideeffect "str ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !361, !srcloc !362
  ret void, !dbg !363
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !364 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !368, !DIExpression(), !369)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !370, !DIExpression(), !371)
    #dbg_declare(ptr %5, !372, !DIExpression(), !373)
    #dbg_declare(ptr %6, !374, !DIExpression(), !375)
  %7 = load ptr, ptr %4, align 8, !dbg !376
  %8 = load ptr, ptr %3, align 8, !dbg !377
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !378
  %10 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $3\0A1:\0Aldaxr ${0:x}, $3\0Astlxr  ${1:w}, ${2:x}, $3\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,*Q,~{memory}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !379, !srcloc !380
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !379
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !379
  store ptr %11, ptr %5, align 8, !dbg !379
  store i32 %12, ptr %6, align 4, !dbg !379
  %13 = load ptr, ptr %5, align 8, !dbg !381
  ret ptr %13, !dbg !382
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !383 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !384, !DIExpression(), !385)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !386, !DIExpression(), !387)
  %5 = load ptr, ptr %4, align 8, !dbg !388
  %6 = load ptr, ptr %3, align 8, !dbg !389
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !390
  call void asm sideeffect "stlr ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !391, !srcloc !392
  ret void, !dbg !393
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !394 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !397, !DIExpression(), !398)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !399, !DIExpression(), !400)
    #dbg_declare(ptr %5, !401, !DIExpression(), !402)
  %6 = load i32, ptr %4, align 4, !dbg !403
  %7 = load ptr, ptr %3, align 8, !dbg !404
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !405
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !406, !srcloc !407
  store i32 %9, ptr %5, align 4, !dbg !406
  %10 = load i32, ptr %5, align 4, !dbg !408
  ret i32 %10, !dbg !409
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !410 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !411, !DIExpression(), !412)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !413, !DIExpression(), !414)
    #dbg_declare(ptr %5, !415, !DIExpression(), !416)
  %6 = load ptr, ptr %4, align 8, !dbg !417
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !419
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !420
  %9 = icmp eq ptr %8, null, !dbg !421
  br i1 %9, label %10, label %23, !dbg !422

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 8, !dbg !423
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !425
  %13 = load ptr, ptr %4, align 8, !dbg !426
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !427
  store ptr %14, ptr %5, align 8, !dbg !428
  %15 = load ptr, ptr %5, align 8, !dbg !429
  %16 = load ptr, ptr %4, align 8, !dbg !431
  %17 = icmp eq ptr %15, %16, !dbg !432
  br i1 %17, label %18, label %19, !dbg !433

18:                                               ; preds = %10
  br label %29, !dbg !434

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 8, !dbg !436
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !437
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !438
  br label %23, !dbg !439

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 8, !dbg !440
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !441
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !442
  store ptr %26, ptr %5, align 8, !dbg !443
  %27 = load ptr, ptr %5, align 8, !dbg !444
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !445
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !446
  br label %29, !dbg !447

29:                                               ; preds = %23, %18
  ret void, !dbg !447
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !448 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !453, !DIExpression(), !454)
    #dbg_declare(ptr %3, !455, !DIExpression(), !456)
  %4 = load ptr, ptr %2, align 8, !dbg !457
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !458
  %6 = call ptr asm sideeffect "ldr ${0:x}, $1", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !459, !srcloc !460
  store ptr %6, ptr %3, align 8, !dbg !459
  %7 = load ptr, ptr %3, align 8, !dbg !461
  ret ptr %7, !dbg !462
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !463 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !466, !DIExpression(), !467)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !468, !DIExpression(), !469)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !470, !DIExpression(), !471)
    #dbg_declare(ptr %7, !472, !DIExpression(), !473)
    #dbg_declare(ptr %8, !474, !DIExpression(), !475)
  %9 = load ptr, ptr %6, align 8, !dbg !476
  %10 = load ptr, ptr %5, align 8, !dbg !477
  %11 = load ptr, ptr %4, align 8, !dbg !478
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !479
  %13 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:x}, $4\0Acmp ${0:x}, ${3:x}\0Ab.ne 2f\0Astlxr  ${1:w}, ${2:x}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !480, !srcloc !481
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !480
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !480
  store ptr %14, ptr %7, align 8, !dbg !480
  store i32 %15, ptr %8, align 4, !dbg !480
  %16 = load ptr, ptr %7, align 8, !dbg !482
  ret ptr %16, !dbg !483
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !484 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !487, !DIExpression(), !488)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !489, !DIExpression(), !490)
    #dbg_declare(ptr %5, !491, !DIExpression(), !492)
  %6 = load ptr, ptr %4, align 8, !dbg !493
  %7 = load ptr, ptr %3, align 8, !dbg !494
  %8 = getelementptr inbounds %struct.vatomicptr_s, ptr %7, i32 0, i32 0, !dbg !495
  %9 = call ptr asm sideeffect "ldr ${0:x}, $2\0Acmp ${0:x}, ${1:x}\0Ab.ne 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldxr ${0:x}, $2\0Acmp ${0:x},  ${1:x}\0Ab.eq 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(ptr %6, ptr elementtype(ptr) %8) #5, !dbg !496, !srcloc !497
  store ptr %9, ptr %5, align 8, !dbg !496
  %10 = load ptr, ptr %5, align 8, !dbg !498
  ret ptr %10, !dbg !499
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !500 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !501, !DIExpression(), !502)
    #dbg_declare(ptr %3, !503, !DIExpression(), !504)
  %4 = load ptr, ptr %2, align 8, !dbg !505
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !506
  %6 = call ptr asm sideeffect "ldar ${0:x}, $1", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !507, !srcloc !508
  store ptr %6, ptr %3, align 8, !dbg !507
  %7 = load ptr, ptr %3, align 8, !dbg !509
  ret ptr %7, !dbg !510
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !511 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !512, !DIExpression(), !513)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !514, !DIExpression(), !515)
  %5 = load i32, ptr %4, align 4, !dbg !516
  %6 = load ptr, ptr %3, align 8, !dbg !517
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !518
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !519, !srcloc !520
  ret void, !dbg !521
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!93, !94, !95, !96, !97, !98, !99}
!llvm.ident = !{!100}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !36, line: 105, type: !27, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !33, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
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
!33 = !{!34, !41, !46, !50, !55, !69, !0, !74, !76, !81, !86, !88}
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
!57 = !DIFile(filename: "libvsync/test/spinlock/rec_mcslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_mcslock_t", file: !59, line: 76, baseType: !60)
!59 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bbdf13c89f7f9ef58783e7be9e852e2c")
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_mcslock_s", file: !59, line: 76, size: 2048, align: 1024, elements: !61)
!61 = !{!62, !67, !68}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !60, file: !59, line: 76, baseType: !63, size: 1024, align: 1024)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcslock_t", file: !13, line: 40, baseType: !64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !13, line: 38, size: 1024, align: 1024, elements: !65)
!65 = !{!66}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !64, file: !13, line: 39, baseType: !17, size: 64, align: 64)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !60, file: !59, line: 76, baseType: !23, size: 32, align: 32, offset: 1024)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !60, file: !59, line: 76, baseType: !27, size: 32, offset: 1056)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !57, line: 12, type: !71, isLocal: false, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 3072, align: 1024, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 3)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !36, line: 106, type: !27, isLocal: true, isDefinition: true)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !59, line: 76, type: !78, isLocal: true, isDefinition: true)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 184, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 23)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !59, line: 76, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 384, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 48)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !59, line: 76, type: !43, isLocal: true, isDefinition: true)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !59, line: 76, type: !90, isLocal: true, isDefinition: true)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 536, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 67)
!93 = !{i32 7, !"Dwarf Version", i32 5}
!94 = !{i32 2, !"Debug Info Version", i32 3}
!95 = !{i32 1, !"wchar_size", i32 4}
!96 = !{i32 8, !"PIC Level", i32 2}
!97 = !{i32 7, !"PIE Level", i32 2}
!98 = !{i32 7, !"uwtable", i32 2}
!99 = !{i32 7, !"frame-pointer", i32 1}
!100 = !{!"Debian clang version 19.1.7 (3+b1)"}
!101 = distinct !DISubprogram(name: "init", scope: !36, file: !36, line: 73, type: !102, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!102 = !DISubroutineType(types: !103)
!103 = !{null}
!104 = !DILocation(line: 75, column: 1, scope: !101)
!105 = distinct !DISubprogram(name: "post", scope: !36, file: !36, line: 82, type: !102, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!106 = !DILocation(line: 84, column: 1, scope: !105)
!107 = distinct !DISubprogram(name: "fini", scope: !36, file: !36, line: 91, type: !102, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!108 = !DILocation(line: 93, column: 1, scope: !107)
!109 = distinct !DISubprogram(name: "cs", scope: !36, file: !36, line: 109, type: !102, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!110 = !DILocation(line: 111, column: 11, scope: !109)
!111 = !DILocation(line: 112, column: 11, scope: !109)
!112 = !DILocation(line: 113, column: 1, scope: !109)
!113 = distinct !DISubprogram(name: "check", scope: !36, file: !36, line: 115, type: !102, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!114 = !DILocation(line: 117, column: 5, scope: !115)
!115 = distinct !DILexicalBlock(scope: !116, file: !36, line: 117, column: 5)
!116 = distinct !DILexicalBlock(scope: !113, file: !36, line: 117, column: 5)
!117 = !DILocation(line: 117, column: 5, scope: !116)
!118 = !DILocation(line: 118, column: 5, scope: !119)
!119 = distinct !DILexicalBlock(scope: !120, file: !36, line: 118, column: 5)
!120 = distinct !DILexicalBlock(scope: !113, file: !36, line: 118, column: 5)
!121 = !DILocation(line: 118, column: 5, scope: !120)
!122 = !DILocation(line: 119, column: 1, scope: !113)
!123 = distinct !DISubprogram(name: "main", scope: !36, file: !36, line: 145, type: !124, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !127)
!124 = !DISubroutineType(types: !125)
!125 = !{!126}
!126 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!127 = !{}
!128 = !DILocalVariable(name: "t", scope: !123, file: !36, line: 147, type: !129)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 192, elements: !72)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !131, line: 27, baseType: !10)
!131 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!132 = !DILocation(line: 147, column: 15, scope: !123)
!133 = !DILocation(line: 154, column: 5, scope: !123)
!134 = !DILocalVariable(name: "i", scope: !135, file: !36, line: 156, type: !6)
!135 = distinct !DILexicalBlock(scope: !123, file: !36, line: 156, column: 5)
!136 = !DILocation(line: 156, column: 21, scope: !135)
!137 = !DILocation(line: 156, column: 10, scope: !135)
!138 = !DILocation(line: 156, column: 28, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !36, line: 156, column: 5)
!140 = !DILocation(line: 156, column: 30, scope: !139)
!141 = !DILocation(line: 156, column: 5, scope: !135)
!142 = !DILocation(line: 157, column: 33, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !36, line: 156, column: 47)
!144 = !DILocation(line: 157, column: 31, scope: !143)
!145 = !DILocation(line: 157, column: 53, scope: !143)
!146 = !DILocation(line: 157, column: 45, scope: !143)
!147 = !DILocation(line: 157, column: 15, scope: !143)
!148 = !DILocation(line: 158, column: 5, scope: !143)
!149 = !DILocation(line: 156, column: 43, scope: !139)
!150 = !DILocation(line: 156, column: 5, scope: !139)
!151 = distinct !{!151, !141, !152, !153}
!152 = !DILocation(line: 158, column: 5, scope: !135)
!153 = !{!"llvm.loop.mustprogress"}
!154 = !DILocation(line: 160, column: 5, scope: !123)
!155 = !DILocalVariable(name: "i", scope: !156, file: !36, line: 162, type: !6)
!156 = distinct !DILexicalBlock(scope: !123, file: !36, line: 162, column: 5)
!157 = !DILocation(line: 162, column: 21, scope: !156)
!158 = !DILocation(line: 162, column: 10, scope: !156)
!159 = !DILocation(line: 162, column: 28, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !36, line: 162, column: 5)
!161 = !DILocation(line: 162, column: 30, scope: !160)
!162 = !DILocation(line: 162, column: 5, scope: !156)
!163 = !DILocation(line: 163, column: 30, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !36, line: 162, column: 47)
!165 = !DILocation(line: 163, column: 28, scope: !164)
!166 = !DILocation(line: 163, column: 15, scope: !164)
!167 = !DILocation(line: 164, column: 5, scope: !164)
!168 = !DILocation(line: 162, column: 43, scope: !160)
!169 = !DILocation(line: 162, column: 5, scope: !160)
!170 = distinct !{!170, !162, !171, !153}
!171 = !DILocation(line: 164, column: 5, scope: !156)
!172 = !DILocation(line: 171, column: 5, scope: !123)
!173 = !DILocation(line: 172, column: 5, scope: !123)
!174 = !DILocation(line: 174, column: 5, scope: !123)
!175 = distinct !DISubprogram(name: "run", scope: !36, file: !36, line: 123, type: !176, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!176 = !DISubroutineType(types: !177)
!177 = !{!5, !5}
!178 = !DILocalVariable(name: "arg", arg: 1, scope: !175, file: !36, line: 123, type: !5)
!179 = !DILocation(line: 123, column: 11, scope: !175)
!180 = !DILocalVariable(name: "tid", scope: !175, file: !36, line: 125, type: !27)
!181 = !DILocation(line: 125, column: 15, scope: !175)
!182 = !DILocation(line: 125, column: 33, scope: !175)
!183 = !DILocation(line: 125, column: 21, scope: !175)
!184 = !DILocalVariable(name: "i", scope: !185, file: !36, line: 129, type: !126)
!185 = distinct !DILexicalBlock(scope: !175, file: !36, line: 129, column: 5)
!186 = !DILocation(line: 129, column: 14, scope: !185)
!187 = !DILocation(line: 129, column: 10, scope: !185)
!188 = !DILocation(line: 129, column: 21, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !36, line: 129, column: 5)
!190 = !DILocation(line: 129, column: 23, scope: !189)
!191 = !DILocation(line: 129, column: 28, scope: !189)
!192 = !DILocation(line: 129, column: 31, scope: !189)
!193 = !DILocation(line: 0, scope: !189)
!194 = !DILocation(line: 129, column: 5, scope: !185)
!195 = !DILocalVariable(name: "j", scope: !196, file: !36, line: 133, type: !126)
!196 = distinct !DILexicalBlock(scope: !197, file: !36, line: 133, column: 9)
!197 = distinct !DILexicalBlock(scope: !189, file: !36, line: 129, column: 63)
!198 = !DILocation(line: 133, column: 18, scope: !196)
!199 = !DILocation(line: 133, column: 14, scope: !196)
!200 = !DILocation(line: 133, column: 25, scope: !201)
!201 = distinct !DILexicalBlock(scope: !196, file: !36, line: 133, column: 9)
!202 = !DILocation(line: 133, column: 27, scope: !201)
!203 = !DILocation(line: 133, column: 32, scope: !201)
!204 = !DILocation(line: 133, column: 35, scope: !201)
!205 = !DILocation(line: 0, scope: !201)
!206 = !DILocation(line: 133, column: 9, scope: !196)
!207 = !DILocation(line: 134, column: 21, scope: !208)
!208 = distinct !DILexicalBlock(scope: !201, file: !36, line: 133, column: 67)
!209 = !DILocation(line: 134, column: 13, scope: !208)
!210 = !DILocation(line: 135, column: 13, scope: !208)
!211 = !DILocation(line: 136, column: 9, scope: !208)
!212 = !DILocation(line: 133, column: 63, scope: !201)
!213 = !DILocation(line: 133, column: 9, scope: !201)
!214 = distinct !{!214, !206, !215, !153}
!215 = !DILocation(line: 136, column: 9, scope: !196)
!216 = !DILocalVariable(name: "j", scope: !217, file: !36, line: 137, type: !126)
!217 = distinct !DILexicalBlock(scope: !197, file: !36, line: 137, column: 9)
!218 = !DILocation(line: 137, column: 18, scope: !217)
!219 = !DILocation(line: 137, column: 14, scope: !217)
!220 = !DILocation(line: 137, column: 25, scope: !221)
!221 = distinct !DILexicalBlock(scope: !217, file: !36, line: 137, column: 9)
!222 = !DILocation(line: 137, column: 27, scope: !221)
!223 = !DILocation(line: 137, column: 32, scope: !221)
!224 = !DILocation(line: 137, column: 35, scope: !221)
!225 = !DILocation(line: 0, scope: !221)
!226 = !DILocation(line: 137, column: 9, scope: !217)
!227 = !DILocation(line: 138, column: 21, scope: !228)
!228 = distinct !DILexicalBlock(scope: !221, file: !36, line: 137, column: 67)
!229 = !DILocation(line: 138, column: 13, scope: !228)
!230 = !DILocation(line: 139, column: 9, scope: !228)
!231 = !DILocation(line: 137, column: 63, scope: !221)
!232 = !DILocation(line: 137, column: 9, scope: !221)
!233 = distinct !{!233, !226, !234, !153}
!234 = !DILocation(line: 139, column: 9, scope: !217)
!235 = !DILocation(line: 140, column: 5, scope: !197)
!236 = !DILocation(line: 129, column: 59, scope: !189)
!237 = !DILocation(line: 129, column: 5, scope: !189)
!238 = distinct !{!238, !194, !239, !153}
!239 = !DILocation(line: 140, column: 5, scope: !185)
!240 = !DILocation(line: 141, column: 5, scope: !175)
!241 = distinct !DISubprogram(name: "acquire", scope: !57, file: !57, line: 15, type: !242, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !127)
!242 = !DISubroutineType(types: !243)
!243 = !{null, !27}
!244 = !DILocalVariable(name: "tid", arg: 1, scope: !241, file: !57, line: 15, type: !27)
!245 = !DILocation(line: 15, column: 19, scope: !241)
!246 = !DILocation(line: 17, column: 32, scope: !241)
!247 = !DILocation(line: 17, column: 44, scope: !241)
!248 = !DILocation(line: 17, column: 38, scope: !241)
!249 = !DILocation(line: 17, column: 5, scope: !241)
!250 = !DILocation(line: 18, column: 1, scope: !241)
!251 = distinct !DISubprogram(name: "rec_mcslock_acquire", scope: !59, file: !59, line: 76, type: !252, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254, !27, !11}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!255 = !DILocalVariable(name: "l", arg: 1, scope: !251, file: !59, line: 76, type: !254)
!256 = !DILocation(line: 76, column: 1, scope: !251)
!257 = !DILocalVariable(name: "id", arg: 2, scope: !251, file: !59, line: 76, type: !27)
!258 = !DILocalVariable(name: "ctx", arg: 3, scope: !251, file: !59, line: 76, type: !11)
!259 = !DILocation(line: 76, column: 1, scope: !260)
!260 = distinct !DILexicalBlock(scope: !261, file: !59, line: 76, column: 1)
!261 = distinct !DILexicalBlock(scope: !251, file: !59, line: 76, column: 1)
!262 = !DILocation(line: 76, column: 1, scope: !261)
!263 = !DILocation(line: 76, column: 1, scope: !264)
!264 = distinct !DILexicalBlock(scope: !251, file: !59, line: 76, column: 1)
!265 = !DILocation(line: 76, column: 1, scope: !266)
!266 = distinct !DILexicalBlock(scope: !264, file: !59, line: 76, column: 1)
!267 = distinct !DISubprogram(name: "release", scope: !57, file: !57, line: 21, type: !242, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !127)
!268 = !DILocalVariable(name: "tid", arg: 1, scope: !267, file: !57, line: 21, type: !27)
!269 = !DILocation(line: 21, column: 19, scope: !267)
!270 = !DILocation(line: 23, column: 39, scope: !267)
!271 = !DILocation(line: 23, column: 33, scope: !267)
!272 = !DILocation(line: 23, column: 5, scope: !267)
!273 = !DILocation(line: 24, column: 1, scope: !267)
!274 = distinct !DISubprogram(name: "rec_mcslock_release", scope: !59, file: !59, line: 76, type: !275, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !254, !11}
!277 = !DILocalVariable(name: "l", arg: 1, scope: !274, file: !59, line: 76, type: !254)
!278 = !DILocation(line: 76, column: 1, scope: !274)
!279 = !DILocalVariable(name: "ctx", arg: 2, scope: !274, file: !59, line: 76, type: !11)
!280 = !DILocation(line: 76, column: 1, scope: !281)
!281 = distinct !DILexicalBlock(scope: !274, file: !59, line: 76, column: 1)
!282 = !DILocation(line: 76, column: 1, scope: !283)
!283 = distinct !DILexicalBlock(scope: !281, file: !59, line: 76, column: 1)
!284 = !DILocation(line: 76, column: 1, scope: !285)
!285 = distinct !DILexicalBlock(scope: !281, file: !59, line: 76, column: 1)
!286 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !287, file: !287, line: 102, type: !288, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!287 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!288 = !DISubroutineType(types: !289)
!289 = !{!27, !290}
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 64)
!291 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!292 = !DILocalVariable(name: "a", arg: 1, scope: !286, file: !287, line: 102, type: !290)
!293 = !DILocation(line: 102, column: 39, scope: !286)
!294 = !DILocalVariable(name: "val", scope: !286, file: !287, line: 104, type: !27)
!295 = !DILocation(line: 104, column: 15, scope: !286)
!296 = !DILocation(line: 107, column: 32, scope: !286)
!297 = !DILocation(line: 107, column: 35, scope: !286)
!298 = !DILocation(line: 105, column: 5, scope: !286)
!299 = !{i64 393651}
!300 = !DILocation(line: 109, column: 12, scope: !286)
!301 = !DILocation(line: 109, column: 5, scope: !286)
!302 = distinct !DISubprogram(name: "mcslock_acquire", scope: !13, file: !13, line: 89, type: !303, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!303 = !DISubroutineType(types: !304)
!304 = !{null, !305, !11}
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!306 = !DILocalVariable(name: "l", arg: 1, scope: !302, file: !13, line: 89, type: !305)
!307 = !DILocation(line: 89, column: 28, scope: !302)
!308 = !DILocalVariable(name: "node", arg: 2, scope: !302, file: !13, line: 89, type: !11)
!309 = !DILocation(line: 89, column: 43, scope: !302)
!310 = !DILocalVariable(name: "pred", scope: !302, file: !13, line: 91, type: !11)
!311 = !DILocation(line: 91, column: 17, scope: !302)
!312 = !DILocation(line: 93, column: 27, scope: !302)
!313 = !DILocation(line: 93, column: 33, scope: !302)
!314 = !DILocation(line: 93, column: 5, scope: !302)
!315 = !DILocation(line: 94, column: 26, scope: !302)
!316 = !DILocation(line: 94, column: 32, scope: !302)
!317 = !DILocation(line: 94, column: 5, scope: !302)
!318 = !DILocation(line: 96, column: 43, scope: !302)
!319 = !DILocation(line: 96, column: 46, scope: !302)
!320 = !DILocation(line: 96, column: 52, scope: !302)
!321 = !DILocation(line: 96, column: 26, scope: !302)
!322 = !DILocation(line: 96, column: 10, scope: !302)
!323 = !DILocation(line: 97, column: 9, scope: !324)
!324 = distinct !DILexicalBlock(scope: !302, file: !13, line: 97, column: 9)
!325 = !DILocation(line: 97, column: 9, scope: !302)
!326 = !DILocation(line: 98, column: 31, scope: !327)
!327 = distinct !DILexicalBlock(scope: !324, file: !13, line: 97, column: 15)
!328 = !DILocation(line: 98, column: 37, scope: !327)
!329 = !DILocation(line: 98, column: 43, scope: !327)
!330 = !DILocation(line: 98, column: 9, scope: !327)
!331 = !DILocation(line: 99, column: 33, scope: !327)
!332 = !DILocation(line: 99, column: 39, scope: !327)
!333 = !DILocation(line: 99, column: 9, scope: !327)
!334 = !DILocation(line: 100, column: 5, scope: !327)
!335 = !DILocation(line: 101, column: 1, scope: !302)
!336 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !287, file: !287, line: 242, type: !337, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!337 = !DISubroutineType(types: !338)
!338 = !{null, !339, !27}
!339 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!340 = !DILocalVariable(name: "a", arg: 1, scope: !336, file: !287, line: 242, type: !339)
!341 = !DILocation(line: 242, column: 34, scope: !336)
!342 = !DILocalVariable(name: "v", arg: 2, scope: !336, file: !287, line: 242, type: !27)
!343 = !DILocation(line: 242, column: 47, scope: !336)
!344 = !DILocation(line: 246, column: 32, scope: !336)
!345 = !DILocation(line: 246, column: 44, scope: !336)
!346 = !DILocation(line: 246, column: 47, scope: !336)
!347 = !DILocation(line: 244, column: 5, scope: !336)
!348 = !{i64 398035}
!349 = !DILocation(line: 248, column: 1, scope: !336)
!350 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !287, file: !287, line: 326, type: !351, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!351 = !DISubroutineType(types: !352)
!352 = !{null, !353, !5}
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!354 = !DILocalVariable(name: "a", arg: 1, scope: !350, file: !287, line: 326, type: !353)
!355 = !DILocation(line: 326, column: 36, scope: !350)
!356 = !DILocalVariable(name: "v", arg: 2, scope: !350, file: !287, line: 326, type: !5)
!357 = !DILocation(line: 326, column: 45, scope: !350)
!358 = !DILocation(line: 330, column: 32, scope: !350)
!359 = !DILocation(line: 330, column: 44, scope: !350)
!360 = !DILocation(line: 330, column: 47, scope: !350)
!361 = !DILocation(line: 328, column: 5, scope: !350)
!362 = !{i64 400824}
!363 = !DILocation(line: 332, column: 1, scope: !350)
!364 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !365, file: !365, line: 199, type: !366, scopeLine: 200, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!365 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!366 = !DISubroutineType(types: !367)
!367 = !{!5, !353, !5}
!368 = !DILocalVariable(name: "a", arg: 1, scope: !364, file: !365, line: 199, type: !353)
!369 = !DILocation(line: 199, column: 31, scope: !364)
!370 = !DILocalVariable(name: "v", arg: 2, scope: !364, file: !365, line: 199, type: !5)
!371 = !DILocation(line: 199, column: 40, scope: !364)
!372 = !DILocalVariable(name: "oldv", scope: !364, file: !365, line: 201, type: !5)
!373 = !DILocation(line: 201, column: 11, scope: !364)
!374 = !DILocalVariable(name: "tmp", scope: !364, file: !365, line: 202, type: !27)
!375 = !DILocation(line: 202, column: 15, scope: !364)
!376 = !DILocation(line: 210, column: 22, scope: !364)
!377 = !DILocation(line: 210, column: 34, scope: !364)
!378 = !DILocation(line: 210, column: 37, scope: !364)
!379 = !DILocation(line: 203, column: 5, scope: !364)
!380 = !{i64 455140, i64 455174, i64 455189, i64 455222, i64 455265}
!381 = !DILocation(line: 212, column: 12, scope: !364)
!382 = !DILocation(line: 212, column: 5, scope: !364)
!383 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !287, file: !287, line: 312, type: !351, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!384 = !DILocalVariable(name: "a", arg: 1, scope: !383, file: !287, line: 312, type: !353)
!385 = !DILocation(line: 312, column: 36, scope: !383)
!386 = !DILocalVariable(name: "v", arg: 2, scope: !383, file: !287, line: 312, type: !5)
!387 = !DILocation(line: 312, column: 45, scope: !383)
!388 = !DILocation(line: 316, column: 32, scope: !383)
!389 = !DILocation(line: 316, column: 44, scope: !383)
!390 = !DILocation(line: 316, column: 47, scope: !383)
!391 = !DILocation(line: 314, column: 5, scope: !383)
!392 = !{i64 400353}
!393 = !DILocation(line: 318, column: 1, scope: !383)
!394 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !287, file: !287, line: 620, type: !395, scopeLine: 621, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!395 = !DISubroutineType(types: !396)
!396 = !{!27, !290, !27}
!397 = !DILocalVariable(name: "a", arg: 1, scope: !394, file: !287, line: 620, type: !290)
!398 = !DILocation(line: 620, column: 43, scope: !394)
!399 = !DILocalVariable(name: "v", arg: 2, scope: !394, file: !287, line: 620, type: !27)
!400 = !DILocation(line: 620, column: 56, scope: !394)
!401 = !DILocalVariable(name: "val", scope: !394, file: !287, line: 622, type: !27)
!402 = !DILocation(line: 622, column: 15, scope: !394)
!403 = !DILocation(line: 636, column: 21, scope: !394)
!404 = !DILocation(line: 636, column: 33, scope: !394)
!405 = !DILocation(line: 636, column: 36, scope: !394)
!406 = !DILocation(line: 623, column: 5, scope: !394)
!407 = !{i64 408532, i64 408564, i64 408597, i64 408617, i64 408634, i64 408655, i64 408670, i64 408686, i64 408718, i64 408752, i64 408772}
!408 = !DILocation(line: 638, column: 12, scope: !394)
!409 = !DILocation(line: 638, column: 5, scope: !394)
!410 = distinct !DISubprogram(name: "mcslock_release", scope: !13, file: !13, line: 110, type: !303, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!411 = !DILocalVariable(name: "l", arg: 1, scope: !410, file: !13, line: 110, type: !305)
!412 = !DILocation(line: 110, column: 28, scope: !410)
!413 = !DILocalVariable(name: "node", arg: 2, scope: !410, file: !13, line: 110, type: !11)
!414 = !DILocation(line: 110, column: 43, scope: !410)
!415 = !DILocalVariable(name: "next", scope: !410, file: !13, line: 112, type: !11)
!416 = !DILocation(line: 112, column: 17, scope: !410)
!417 = !DILocation(line: 114, column: 30, scope: !418)
!418 = distinct !DILexicalBlock(scope: !410, file: !13, line: 114, column: 9)
!419 = !DILocation(line: 114, column: 36, scope: !418)
!420 = !DILocation(line: 114, column: 9, scope: !418)
!421 = !DILocation(line: 114, column: 42, scope: !418)
!422 = !DILocation(line: 114, column: 9, scope: !410)
!423 = !DILocation(line: 115, column: 54, scope: !424)
!424 = distinct !DILexicalBlock(scope: !418, file: !13, line: 114, column: 51)
!425 = !DILocation(line: 115, column: 57, scope: !424)
!426 = !DILocation(line: 115, column: 63, scope: !424)
!427 = !DILocation(line: 115, column: 30, scope: !424)
!428 = !DILocation(line: 115, column: 14, scope: !424)
!429 = !DILocation(line: 116, column: 13, scope: !430)
!430 = distinct !DILexicalBlock(scope: !424, file: !13, line: 116, column: 13)
!431 = !DILocation(line: 116, column: 21, scope: !430)
!432 = !DILocation(line: 116, column: 18, scope: !430)
!433 = !DILocation(line: 116, column: 13, scope: !424)
!434 = !DILocation(line: 117, column: 13, scope: !435)
!435 = distinct !DILexicalBlock(scope: !430, file: !13, line: 116, column: 27)
!436 = !DILocation(line: 119, column: 35, scope: !424)
!437 = !DILocation(line: 119, column: 41, scope: !424)
!438 = !DILocation(line: 119, column: 9, scope: !424)
!439 = !DILocation(line: 120, column: 5, scope: !424)
!440 = !DILocation(line: 121, column: 47, scope: !410)
!441 = !DILocation(line: 121, column: 53, scope: !410)
!442 = !DILocation(line: 121, column: 26, scope: !410)
!443 = !DILocation(line: 121, column: 10, scope: !410)
!444 = !DILocation(line: 122, column: 26, scope: !410)
!445 = !DILocation(line: 122, column: 32, scope: !410)
!446 = !DILocation(line: 122, column: 5, scope: !410)
!447 = !DILocation(line: 123, column: 1, scope: !410)
!448 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !287, file: !287, line: 198, type: !449, scopeLine: 199, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!449 = !DISubroutineType(types: !450)
!450 = !{!5, !451}
!451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !452, size: 64)
!452 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!453 = !DILocalVariable(name: "a", arg: 1, scope: !448, file: !287, line: 198, type: !451)
!454 = !DILocation(line: 198, column: 41, scope: !448)
!455 = !DILocalVariable(name: "val", scope: !448, file: !287, line: 200, type: !5)
!456 = !DILocation(line: 200, column: 11, scope: !448)
!457 = !DILocation(line: 203, column: 32, scope: !448)
!458 = !DILocation(line: 203, column: 35, scope: !448)
!459 = !DILocation(line: 201, column: 5, scope: !448)
!460 = !{i64 396623}
!461 = !DILocation(line: 205, column: 12, scope: !448)
!462 = !DILocation(line: 205, column: 5, scope: !448)
!463 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !365, file: !365, line: 537, type: !464, scopeLine: 538, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!464 = !DISubroutineType(types: !465)
!465 = !{!5, !353, !5, !5}
!466 = !DILocalVariable(name: "a", arg: 1, scope: !463, file: !365, line: 537, type: !353)
!467 = !DILocation(line: 537, column: 38, scope: !463)
!468 = !DILocalVariable(name: "e", arg: 2, scope: !463, file: !365, line: 537, type: !5)
!469 = !DILocation(line: 537, column: 47, scope: !463)
!470 = !DILocalVariable(name: "v", arg: 3, scope: !463, file: !365, line: 537, type: !5)
!471 = !DILocation(line: 537, column: 56, scope: !463)
!472 = !DILocalVariable(name: "oldv", scope: !463, file: !365, line: 539, type: !5)
!473 = !DILocation(line: 539, column: 11, scope: !463)
!474 = !DILocalVariable(name: "tmp", scope: !463, file: !365, line: 540, type: !27)
!475 = !DILocation(line: 540, column: 15, scope: !463)
!476 = !DILocation(line: 551, column: 22, scope: !463)
!477 = !DILocation(line: 551, column: 36, scope: !463)
!478 = !DILocation(line: 551, column: 48, scope: !463)
!479 = !DILocation(line: 551, column: 51, scope: !463)
!480 = !DILocation(line: 541, column: 5, scope: !463)
!481 = !{i64 465478, i64 465512, i64 465527, i64 465559, i64 465593, i64 465613, i64 465656, i64 465685}
!482 = !DILocation(line: 553, column: 12, scope: !463)
!483 = !DILocation(line: 553, column: 5, scope: !463)
!484 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !287, file: !287, line: 2160, type: !485, scopeLine: 2161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!485 = !DISubroutineType(types: !486)
!486 = !{!5, !451, !5}
!487 = !DILocalVariable(name: "a", arg: 1, scope: !484, file: !287, line: 2160, type: !451)
!488 = !DILocation(line: 2160, column: 46, scope: !484)
!489 = !DILocalVariable(name: "v", arg: 2, scope: !484, file: !287, line: 2160, type: !5)
!490 = !DILocation(line: 2160, column: 55, scope: !484)
!491 = !DILocalVariable(name: "val", scope: !484, file: !287, line: 2162, type: !5)
!492 = !DILocation(line: 2162, column: 11, scope: !484)
!493 = !DILocation(line: 2176, column: 21, scope: !484)
!494 = !DILocation(line: 2176, column: 33, scope: !484)
!495 = !DILocation(line: 2176, column: 36, scope: !484)
!496 = !DILocation(line: 2163, column: 5, scope: !484)
!497 = !{i64 448602, i64 448633, i64 448666, i64 448686, i64 448703, i64 448724, i64 448739, i64 448755, i64 448786, i64 448820, i64 448840}
!498 = !DILocation(line: 2178, column: 12, scope: !484)
!499 = !DILocation(line: 2178, column: 5, scope: !484)
!500 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !287, file: !287, line: 182, type: !449, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!501 = !DILocalVariable(name: "a", arg: 1, scope: !500, file: !287, line: 182, type: !451)
!502 = !DILocation(line: 182, column: 41, scope: !500)
!503 = !DILocalVariable(name: "val", scope: !500, file: !287, line: 184, type: !5)
!504 = !DILocation(line: 184, column: 11, scope: !500)
!505 = !DILocation(line: 187, column: 32, scope: !500)
!506 = !DILocation(line: 187, column: 35, scope: !500)
!507 = !DILocation(line: 185, column: 5, scope: !500)
!508 = !{i64 396123}
!509 = !DILocation(line: 189, column: 12, scope: !500)
!510 = !DILocation(line: 189, column: 5, scope: !500)
!511 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !287, file: !287, line: 228, type: !337, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !127)
!512 = !DILocalVariable(name: "a", arg: 1, scope: !511, file: !287, line: 228, type: !339)
!513 = !DILocation(line: 228, column: 34, scope: !511)
!514 = !DILocalVariable(name: "v", arg: 2, scope: !511, file: !287, line: 228, type: !27)
!515 = !DILocation(line: 228, column: 47, scope: !511)
!516 = !DILocation(line: 232, column: 32, scope: !511)
!517 = !DILocation(line: 232, column: 44, scope: !511)
!518 = !DILocation(line: 232, column: 47, scope: !511)
!519 = !DILocation(line: 230, column: 5, scope: !511)
!520 = !{i64 397565}
!521 = !DILocation(line: 234, column: 1, scope: !511)
