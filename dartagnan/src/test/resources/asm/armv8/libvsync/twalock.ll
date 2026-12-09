; ModuleID = '/opt/libvsync/test/spinlock/twalock.c'
source_filename = "/opt/libvsync/test/spinlock/twalock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.twalock_s = type { %struct.vatomic32_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }
%struct.twa_counter_s = type { %struct.vatomic32_s, [124 x i8] }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !62
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !12
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 0)\00", align 1, !dbg !28
@lock = dso_local global %struct.twalock_s zeroinitializer, align 4, !dbg !33
@g_vtwa_array = dso_local global [4096 x %struct.twa_counter_s] zeroinitializer, align 128, !dbg !53

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !72 {
  ret void, !dbg !75
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !76 {
  ret void, !dbg !77
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !78 {
  ret void, !dbg !79
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !80 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !81
  %2 = add i32 %1, 1, !dbg !81
  store i32 %2, ptr @g_cs_x, align 4, !dbg !81
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !82
  %4 = add i32 %3, 1, !dbg !82
  store i32 %4, ptr @g_cs_y, align 4, !dbg !82
  ret void, !dbg !83
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !84 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !85
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !85
  %3 = icmp eq i32 %1, %2, !dbg !85
  br i1 %3, label %4, label %5, !dbg !88

4:                                                ; preds = %0
  br label %6, !dbg !88

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !85
  unreachable, !dbg !85

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !89
  %8 = icmp eq i32 %7, 3, !dbg !89
  br i1 %8, label %9, label %10, !dbg !92

9:                                                ; preds = %6
  br label %11, !dbg !92

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !89
  unreachable, !dbg !89

11:                                               ; preds = %9
  ret void, !dbg !93
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !94 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !99, !DIExpression(), !105)
  call void @init(), !dbg !106
    #dbg_declare(ptr %3, !107, !DIExpression(), !109)
  store i64 0, ptr %3, align 8, !dbg !109
  br label %5, !dbg !110

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !111
  %7 = icmp ult i64 %6, 3, !dbg !113
  br i1 %7, label %8, label %17, !dbg !114

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !115
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !117
  %11 = load i64, ptr %3, align 8, !dbg !118
  %12 = inttoptr i64 %11 to ptr, !dbg !119
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !120
  br label %14, !dbg !121

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !122
  %16 = add i64 %15, 1, !dbg !122
  store i64 %16, ptr %3, align 8, !dbg !122
  br label %5, !dbg !123, !llvm.loop !124

17:                                               ; preds = %5
  call void @post(), !dbg !127
    #dbg_declare(ptr %4, !128, !DIExpression(), !130)
  store i64 0, ptr %4, align 8, !dbg !130
  br label %18, !dbg !131

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !132
  %20 = icmp ult i64 %19, 3, !dbg !134
  br i1 %20, label %21, label %29, !dbg !135

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !136
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !138
  %24 = load i64, ptr %23, align 8, !dbg !138
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !139
  br label %26, !dbg !140

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !141
  %28 = add i64 %27, 1, !dbg !141
  store i64 %28, ptr %4, align 8, !dbg !141
  br label %18, !dbg !142, !llvm.loop !143

29:                                               ; preds = %18
  call void @check(), !dbg !145
  call void @fini(), !dbg !146
  ret i32 0, !dbg !147
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !148 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !151, !DIExpression(), !152)
    #dbg_declare(ptr %3, !153, !DIExpression(), !154)
  %7 = load ptr, ptr %2, align 8, !dbg !155
  %8 = ptrtoint ptr %7 to i64, !dbg !156
  %9 = trunc i64 %8 to i32, !dbg !156
  store i32 %9, ptr %3, align 4, !dbg !154
    #dbg_declare(ptr %4, !157, !DIExpression(), !159)
  store i32 0, ptr %4, align 4, !dbg !159
  br label %10, !dbg !160

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !161
  %12 = icmp eq i32 %11, 0, !dbg !163
  br i1 %12, label %22, label %13, !dbg !164

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !165
  %15 = icmp eq i32 %14, 1, !dbg !165
  br i1 %15, label %16, label %20, !dbg !165

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !165
  %18 = add i32 %17, 1, !dbg !165
  %19 = icmp ult i32 %18, 1, !dbg !165
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !166
  br label %22, !dbg !164

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !167

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !168, !DIExpression(), !171)
  store i32 0, ptr %5, align 4, !dbg !171
  br label %25, !dbg !172

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !173
  %27 = icmp eq i32 %26, 0, !dbg !175
  br i1 %27, label %37, label %28, !dbg !176

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !177
  %30 = icmp eq i32 %29, 1, !dbg !177
  br i1 %30, label %31, label %35, !dbg !177

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !177
  %33 = add i32 %32, 1, !dbg !177
  %34 = icmp ult i32 %33, 1, !dbg !177
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !178
  br label %37, !dbg !176

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !179

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !180
  call void @acquire(i32 noundef %40), !dbg !182
  call void @cs(), !dbg !183
  br label %41, !dbg !184

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !185
  %43 = add nsw i32 %42, 1, !dbg !185
  store i32 %43, ptr %5, align 4, !dbg !185
  br label %25, !dbg !186, !llvm.loop !187

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !189, !DIExpression(), !191)
  store i32 0, ptr %6, align 4, !dbg !191
  br label %45, !dbg !192

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !193
  %47 = icmp eq i32 %46, 0, !dbg !195
  br i1 %47, label %57, label %48, !dbg !196

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !197
  %50 = icmp eq i32 %49, 1, !dbg !197
  br i1 %50, label %51, label %55, !dbg !197

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !197
  %53 = add i32 %52, 1, !dbg !197
  %54 = icmp ult i32 %53, 1, !dbg !197
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !198
  br label %57, !dbg !196

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !199

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !200
  call void @release(i32 noundef %60), !dbg !202
  br label %61, !dbg !203

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !204
  %63 = add nsw i32 %62, 1, !dbg !204
  store i32 %63, ptr %6, align 4, !dbg !204
  br label %45, !dbg !205, !llvm.loop !206

64:                                               ; preds = %57
  br label %65, !dbg !208

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !209
  %67 = add nsw i32 %66, 1, !dbg !209
  store i32 %67, ptr %4, align 4, !dbg !209
  br label %10, !dbg !210, !llvm.loop !211

68:                                               ; preds = %22
  ret ptr null, !dbg !213
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !214 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !217, !DIExpression(), !218)
  %4 = load i32, ptr %2, align 4, !dbg !219
  %5 = icmp eq i32 %4, 2, !dbg !221
  br i1 %5, label %6, label %11, !dbg !222

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !223, !DIExpression(), !227)
  %7 = call i1 @twalock_tryacquire(ptr noundef @lock), !dbg !228
  %8 = zext i1 %7 to i8, !dbg !227
  store i8 %8, ptr %3, align 1, !dbg !227
  %9 = load i8, ptr %3, align 1, !dbg !229
  %10 = trunc i8 %9 to i1, !dbg !229
  call void @verification_assume(i1 noundef %10), !dbg !230
  br label %12, !dbg !231

11:                                               ; preds = %1
  call void @twalock_acquire(ptr noundef @lock), !dbg !232
  br label %12

12:                                               ; preds = %11, %6
  ret void, !dbg !234
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @twalock_tryacquire(ptr noundef %0) #0 !dbg !235 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !239, !DIExpression(), !240)
    #dbg_declare(ptr %3, !241, !DIExpression(), !242)
  %4 = load ptr, ptr %2, align 8, !dbg !243
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !244
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !245
  store i32 %6, ptr %3, align 4, !dbg !242
  %7 = load ptr, ptr %2, align 8, !dbg !246
  %8 = getelementptr inbounds %struct.twalock_s, ptr %7, i32 0, i32 0, !dbg !247
  %9 = load i32, ptr %3, align 4, !dbg !248
  %10 = load i32, ptr %3, align 4, !dbg !249
  %11 = add i32 %10, 1, !dbg !250
  %12 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %8, i32 noundef %9, i32 noundef %11), !dbg !251
  %13 = load i32, ptr %3, align 4, !dbg !252
  %14 = icmp eq i32 %12, %13, !dbg !253
  ret i1 %14, !dbg !254
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_assume(i1 noundef %0) #0 !dbg !255 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !259, !DIExpression(), !260)
  br label %4, !dbg !261

4:                                                ; preds = %1
  br label %5, !dbg !262

5:                                                ; preds = %4
  %6 = load i8, ptr %2, align 1, !dbg !264
  %7 = trunc i8 %6 to i1, !dbg !264
  br label %8, !dbg !264

8:                                                ; preds = %5
  br label %9, !dbg !266

9:                                                ; preds = %8
  br label %10, !dbg !264

10:                                               ; preds = %9
  br label %11, !dbg !262

11:                                               ; preds = %10
  ret void, !dbg !268
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @twalock_acquire(ptr noundef %0) #0 !dbg !269 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !272, !DIExpression(), !273)
    #dbg_declare(ptr %3, !274, !DIExpression(), !275)
  %5 = load ptr, ptr %2, align 8, !dbg !276
  %6 = getelementptr inbounds %struct.twalock_s, ptr %5, i32 0, i32 0, !dbg !277
  %7 = call i32 @vatomic32_get_inc_rlx(ptr noundef %6), !dbg !278
  store i32 %7, ptr %3, align 4, !dbg !275
    #dbg_declare(ptr %4, !279, !DIExpression(), !280)
  %8 = load i32, ptr %3, align 4, !dbg !281
  %9 = load ptr, ptr %2, align 8, !dbg !281
  %10 = getelementptr inbounds %struct.twalock_s, ptr %9, i32 0, i32 1, !dbg !281
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !281
  %12 = sub i32 %8, %11, !dbg !281
  store i32 %12, ptr %4, align 4, !dbg !280
  %13 = load i32, ptr %4, align 4, !dbg !282
  %14 = icmp eq i32 %13, 0, !dbg !284
  br i1 %14, label %15, label %16, !dbg !285

15:                                               ; preds = %1
  br label %27, !dbg !286

16:                                               ; preds = %1
  %17 = load i32, ptr %4, align 4, !dbg !288
  %18 = icmp ugt i32 %17, 1, !dbg !290
  br i1 %18, label %19, label %22, !dbg !291

19:                                               ; preds = %16
  %20 = load ptr, ptr %2, align 8, !dbg !292
  %21 = load i32, ptr %3, align 4, !dbg !294
  call void @_twalock_acquire_slowpath(ptr noundef %20, i32 noundef %21), !dbg !295
  br label %22, !dbg !296

22:                                               ; preds = %19, %16
  %23 = load ptr, ptr %2, align 8, !dbg !297
  %24 = getelementptr inbounds %struct.twalock_s, ptr %23, i32 0, i32 1, !dbg !298
  %25 = load i32, ptr %3, align 4, !dbg !299
  %26 = call i32 @vatomic32_await_eq_acq(ptr noundef %24, i32 noundef %25), !dbg !300
  br label %27, !dbg !301

27:                                               ; preds = %22, %15
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !302 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !303, !DIExpression(), !304)
  br label %3, !dbg !305

3:                                                ; preds = %1
  br label %4, !dbg !306

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !308
  br label %6, !dbg !308

6:                                                ; preds = %4
  br label %7, !dbg !310

7:                                                ; preds = %6
  br label %8, !dbg !308

8:                                                ; preds = %7
  br label %9, !dbg !306

9:                                                ; preds = %8
  call void @twalock_release(ptr noundef @lock), !dbg !312
  ret void, !dbg !313
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @twalock_release(ptr noundef %0) #0 !dbg !314 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !315, !DIExpression(), !316)
    #dbg_declare(ptr %3, !317, !DIExpression(), !318)
  %4 = load ptr, ptr %2, align 8, !dbg !319
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !320
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !321
  %7 = add i32 %6, 1, !dbg !322
  store i32 %7, ptr %3, align 4, !dbg !318
  %8 = load ptr, ptr %2, align 8, !dbg !323
  %9 = getelementptr inbounds %struct.twalock_s, ptr %8, i32 0, i32 1, !dbg !324
  %10 = load i32, ptr %3, align 4, !dbg !325
  call void @vatomic32_write_rel(ptr noundef %9, i32 noundef %10), !dbg !326
  %11 = load i32, ptr %3, align 4, !dbg !327
  %12 = add i32 %11, 1, !dbg !327
  %13 = urem i32 %12, 4096, !dbg !327
  %14 = zext i32 %13 to i64, !dbg !327
  %15 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i64 0, i64 %14, !dbg !327
  %16 = getelementptr inbounds %struct.twa_counter_s, ptr %15, i32 0, i32 0, !dbg !327
  call void @vatomic32_inc_rel(ptr noundef %16), !dbg !328
  ret void, !dbg !329
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !330 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !336, !DIExpression(), !337)
    #dbg_declare(ptr %3, !338, !DIExpression(), !339)
  %4 = load ptr, ptr %2, align 8, !dbg !340
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !341
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !342, !srcloc !343
  store i32 %6, ptr %3, align 4, !dbg !342
  %7 = load i32, ptr %3, align 4, !dbg !344
  ret i32 %7, !dbg !345
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !346 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !351, !DIExpression(), !352)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !353, !DIExpression(), !354)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !355, !DIExpression(), !356)
    #dbg_declare(ptr %7, !357, !DIExpression(), !358)
    #dbg_declare(ptr %8, !359, !DIExpression(), !360)
  %9 = load i32, ptr %6, align 4, !dbg !361
  %10 = load i32, ptr %5, align 4, !dbg !362
  %11 = load ptr, ptr %4, align 8, !dbg !363
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !364
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !365, !srcloc !366
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !365
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !365
  store i32 %14, ptr %7, align 4, !dbg !365
  store i32 %15, ptr %8, align 4, !dbg !365
  %16 = load i32, ptr %7, align 4, !dbg !367
  ret i32 %16, !dbg !368
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !369 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !373, !DIExpression(), !374)
  %3 = load ptr, ptr %2, align 8, !dbg !375
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !376
  ret i32 %4, !dbg !377
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @_twalock_acquire_slowpath(ptr noundef %0, i32 noundef %1) #0 !dbg !378 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !381, !DIExpression(), !382)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !383, !DIExpression(), !384)
    #dbg_declare(ptr %5, !385, !DIExpression(), !386)
  %9 = load i32, ptr %4, align 4, !dbg !387
  %10 = urem i32 %9, 4096, !dbg !387
  store i32 %10, ptr %5, align 4, !dbg !386
    #dbg_declare(ptr %6, !388, !DIExpression(), !389)
  %11 = load i32, ptr %5, align 4, !dbg !390
  %12 = zext i32 %11 to i64, !dbg !390
  %13 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i64 0, i64 %12, !dbg !390
  %14 = getelementptr inbounds %struct.twa_counter_s, ptr %13, i32 0, i32 0, !dbg !390
  %15 = call i32 @vatomic32_read_acq(ptr noundef %14), !dbg !391
  store i32 %15, ptr %6, align 4, !dbg !389
    #dbg_declare(ptr %7, !392, !DIExpression(), !393)
  %16 = load ptr, ptr %3, align 8, !dbg !394
  %17 = getelementptr inbounds %struct.twalock_s, ptr %16, i32 0, i32 1, !dbg !395
  %18 = call i32 @vatomic32_read_rlx(ptr noundef %17), !dbg !396
  store i32 %18, ptr %7, align 4, !dbg !393
    #dbg_declare(ptr %8, !397, !DIExpression(), !398)
  %19 = load i32, ptr %4, align 4, !dbg !399
  %20 = load i32, ptr %7, align 4, !dbg !399
  %21 = sub i32 %19, %20, !dbg !399
  store i32 %21, ptr %8, align 4, !dbg !398
  br label %22, !dbg !400

22:                                               ; preds = %25, %2
  %23 = load i32, ptr %8, align 4, !dbg !401
  %24 = icmp ugt i32 %23, 1, !dbg !402
  br i1 %24, label %25, label %37, !dbg !400

25:                                               ; preds = %22
  %26 = load i32, ptr %5, align 4, !dbg !403
  %27 = zext i32 %26 to i64, !dbg !403
  %28 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i64 0, i64 %27, !dbg !403
  %29 = getelementptr inbounds %struct.twa_counter_s, ptr %28, i32 0, i32 0, !dbg !403
  %30 = load i32, ptr %6, align 4, !dbg !405
  %31 = call i32 @vatomic32_await_neq_acq(ptr noundef %29, i32 noundef %30), !dbg !406
  store i32 %31, ptr %6, align 4, !dbg !407
  %32 = load i32, ptr %4, align 4, !dbg !408
  %33 = load ptr, ptr %3, align 8, !dbg !408
  %34 = getelementptr inbounds %struct.twalock_s, ptr %33, i32 0, i32 1, !dbg !408
  %35 = call i32 @vatomic32_read_rlx(ptr noundef %34), !dbg !408
  %36 = sub i32 %32, %35, !dbg !408
  store i32 %36, ptr %8, align 4, !dbg !409
  br label %22, !dbg !400, !llvm.loop !410

37:                                               ; preds = %22
  ret void, !dbg !412
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !413 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !416, !DIExpression(), !417)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !418, !DIExpression(), !419)
    #dbg_declare(ptr %5, !420, !DIExpression(), !421)
  %6 = load i32, ptr %4, align 4, !dbg !422
  %7 = load ptr, ptr %3, align 8, !dbg !423
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !424
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.eq 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.ne 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !425, !srcloc !426
  store i32 %9, ptr %5, align 4, !dbg !425
  %10 = load i32, ptr %5, align 4, !dbg !427
  ret i32 %10, !dbg !428
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !429 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !432, !DIExpression(), !433)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !434, !DIExpression(), !435)
    #dbg_declare(ptr %5, !436, !DIExpression(), !437)
    #dbg_declare(ptr %6, !438, !DIExpression(), !439)
    #dbg_declare(ptr %7, !440, !DIExpression(), !441)
  %8 = load i32, ptr %4, align 4, !dbg !442
  %9 = load ptr, ptr %3, align 8, !dbg !443
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !444
  %11 = call { i32, i32, i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Aadd ${1:w}, ${0:w}, ${3:w}\0Astxr ${2:w}, ${1:w}, $4\0Acbnz ${2:w}, 1b\0A", "=&r,=&r,=&r,=&r,*Q,3,~{memory},~{cc}"(ptr elementtype(i32) %10, i32 %8) #5, !dbg !442, !srcloc !445
  %12 = extractvalue { i32, i32, i32, i32 } %11, 0, !dbg !442
  %13 = extractvalue { i32, i32, i32, i32 } %11, 1, !dbg !442
  %14 = extractvalue { i32, i32, i32, i32 } %11, 2, !dbg !442
  %15 = extractvalue { i32, i32, i32, i32 } %11, 3, !dbg !442
  store i32 %12, ptr %5, align 4, !dbg !442
  store i32 %13, ptr %7, align 4, !dbg !442
  store i32 %14, ptr %6, align 4, !dbg !442
  store i32 %15, ptr %4, align 4, !dbg !442
  %16 = load i32, ptr %5, align 4, !dbg !446
  ret i32 %16, !dbg !447
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !448 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !449, !DIExpression(), !450)
    #dbg_declare(ptr %3, !451, !DIExpression(), !452)
  %4 = load ptr, ptr %2, align 8, !dbg !453
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !454
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !455, !srcloc !456
  store i32 %6, ptr %3, align 4, !dbg !455
  %7 = load i32, ptr %3, align 4, !dbg !457
  ret i32 %7, !dbg !458
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !459 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !460, !DIExpression(), !461)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !462, !DIExpression(), !463)
    #dbg_declare(ptr %5, !464, !DIExpression(), !465)
  %6 = load i32, ptr %4, align 4, !dbg !466
  %7 = load ptr, ptr %3, align 8, !dbg !467
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !468
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.ne 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.eq 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #5, !dbg !469, !srcloc !470
  store i32 %9, ptr %5, align 4, !dbg !469
  %10 = load i32, ptr %5, align 4, !dbg !471
  ret i32 %10, !dbg !472
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !473 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !476, !DIExpression(), !477)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !478, !DIExpression(), !479)
  %5 = load i32, ptr %4, align 4, !dbg !480
  %6 = load ptr, ptr %3, align 8, !dbg !481
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !482
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !483, !srcloc !484
  ret void, !dbg !485
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !486 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !489, !DIExpression(), !490)
  %3 = load ptr, ptr %2, align 8, !dbg !491
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !492
  ret void, !dbg !493
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !494 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !495, !DIExpression(), !496)
  %3 = load ptr, ptr %2, align 8, !dbg !497
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !498
  ret i32 %4, !dbg !499
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !500 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !501, !DIExpression(), !502)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !503, !DIExpression(), !504)
    #dbg_declare(ptr %5, !505, !DIExpression(), !506)
    #dbg_declare(ptr %6, !507, !DIExpression(), !508)
    #dbg_declare(ptr %7, !509, !DIExpression(), !510)
  %8 = load i32, ptr %4, align 4, !dbg !511
  %9 = load ptr, ptr %3, align 8, !dbg !512
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !513
  %11 = call { i32, i32, i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:w}, $4\0Aadd ${1:w}, ${0:w}, ${3:w}\0Astlxr ${2:w}, ${1:w}, $4\0Acbnz ${2:w}, 1b\0A", "=&r,=&r,=&r,=&r,*Q,3,~{memory},~{cc}"(ptr elementtype(i32) %10, i32 %8) #5, !dbg !511, !srcloc !514
  %12 = extractvalue { i32, i32, i32, i32 } %11, 0, !dbg !511
  %13 = extractvalue { i32, i32, i32, i32 } %11, 1, !dbg !511
  %14 = extractvalue { i32, i32, i32, i32 } %11, 2, !dbg !511
  %15 = extractvalue { i32, i32, i32, i32 } %11, 3, !dbg !511
  store i32 %12, ptr %5, align 4, !dbg !511
  store i32 %13, ptr %7, align 4, !dbg !511
  store i32 %14, ptr %6, align 4, !dbg !511
  store i32 %15, ptr %4, align 4, !dbg !511
  %16 = load i32, ptr %5, align 4, !dbg !515
  ret i32 %16, !dbg !516
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!64, !65, !66, !67, !68, !69, !70}
!llvm.ident = !{!71}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !14, line: 105, type: !46, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !11, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/twalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "846d5f6ae07ec29117041002a0d05a29")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !{!12, !19, !24, !28, !33, !53, !0, !62}
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !15, isLocal: true, isDefinition: true)
!14 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!15 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 136, elements: !17)
!16 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!17 = !{!18}
!18 = !DISubrange(count: 17)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 408, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 51)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !14, line: 117, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 136, elements: !17)
!27 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !14, line: 118, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 176, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 22)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !35, line: 10, type: !36, isLocal: false, isDefinition: true)
!35 = !DIFile(filename: "libvsync/test/spinlock/twalock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "846d5f6ae07ec29117041002a0d05a29")
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "twalock_t", file: !37, line: 56, baseType: !38)
!37 = !DIFile(filename: "libvsync/include/vsync/spinlock/twalock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "dd9cdbadae5c5b66ad80efa91fa13399")
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "twalock_s", file: !37, line: 53, size: 64, elements: !39)
!39 = !{!40, !52}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "ticket", scope: !38, file: !37, line: 54, baseType: !41, size: 32, align: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !42, line: 35, baseType: !43)
!42 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !42, line: 33, size: 32, align: 32, elements: !44)
!44 = !{!45}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !43, file: !42, line: 34, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !47)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !48, line: 26, baseType: !49)
!48 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !50, line: 42, baseType: !51)
!50 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!51 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "grant", scope: !38, file: !37, line: 55, baseType: !41, size: 32, align: 32, offset: 32)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "g_vtwa_array", scope: !2, file: !35, line: 9, type: !55, isLocal: false, isDefinition: true, align: 1024)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 4194304, align: 1024, elements: !60)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "twa_counter_t", file: !37, line: 37, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "twa_counter_s", file: !37, line: 35, size: 1024, align: 1024, elements: !58)
!58 = !{!59}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !57, file: !37, line: 36, baseType: !41, size: 32, align: 32)
!60 = !{!61}
!61 = !DISubrange(count: 4096)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !14, line: 106, type: !46, isLocal: true, isDefinition: true)
!64 = !{i32 7, !"Dwarf Version", i32 5}
!65 = !{i32 2, !"Debug Info Version", i32 3}
!66 = !{i32 1, !"wchar_size", i32 4}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"PIE Level", i32 2}
!69 = !{i32 7, !"uwtable", i32 2}
!70 = !{i32 7, !"frame-pointer", i32 1}
!71 = !{!"Debian clang version 19.1.7 (3+b1)"}
!72 = distinct !DISubprogram(name: "init", scope: !14, file: !14, line: 73, type: !73, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!73 = !DISubroutineType(types: !74)
!74 = !{null}
!75 = !DILocation(line: 75, column: 1, scope: !72)
!76 = distinct !DISubprogram(name: "post", scope: !14, file: !14, line: 82, type: !73, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!77 = !DILocation(line: 84, column: 1, scope: !76)
!78 = distinct !DISubprogram(name: "fini", scope: !14, file: !14, line: 91, type: !73, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!79 = !DILocation(line: 93, column: 1, scope: !78)
!80 = distinct !DISubprogram(name: "cs", scope: !14, file: !14, line: 109, type: !73, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!81 = !DILocation(line: 111, column: 11, scope: !80)
!82 = !DILocation(line: 112, column: 11, scope: !80)
!83 = !DILocation(line: 113, column: 1, scope: !80)
!84 = distinct !DISubprogram(name: "check", scope: !14, file: !14, line: 115, type: !73, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DILocation(line: 117, column: 5, scope: !86)
!86 = distinct !DILexicalBlock(scope: !87, file: !14, line: 117, column: 5)
!87 = distinct !DILexicalBlock(scope: !84, file: !14, line: 117, column: 5)
!88 = !DILocation(line: 117, column: 5, scope: !87)
!89 = !DILocation(line: 118, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !91, file: !14, line: 118, column: 5)
!91 = distinct !DILexicalBlock(scope: !84, file: !14, line: 118, column: 5)
!92 = !DILocation(line: 118, column: 5, scope: !91)
!93 = !DILocation(line: 119, column: 1, scope: !84)
!94 = distinct !DISubprogram(name: "main", scope: !14, file: !14, line: 145, type: !95, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !98)
!95 = !DISubroutineType(types: !96)
!96 = !{!97}
!97 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!98 = !{}
!99 = !DILocalVariable(name: "t", scope: !94, file: !14, line: 147, type: !100)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !101, size: 192, elements: !103)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !102, line: 27, baseType: !10)
!102 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!103 = !{!104}
!104 = !DISubrange(count: 3)
!105 = !DILocation(line: 147, column: 15, scope: !94)
!106 = !DILocation(line: 154, column: 5, scope: !94)
!107 = !DILocalVariable(name: "i", scope: !108, file: !14, line: 156, type: !6)
!108 = distinct !DILexicalBlock(scope: !94, file: !14, line: 156, column: 5)
!109 = !DILocation(line: 156, column: 21, scope: !108)
!110 = !DILocation(line: 156, column: 10, scope: !108)
!111 = !DILocation(line: 156, column: 28, scope: !112)
!112 = distinct !DILexicalBlock(scope: !108, file: !14, line: 156, column: 5)
!113 = !DILocation(line: 156, column: 30, scope: !112)
!114 = !DILocation(line: 156, column: 5, scope: !108)
!115 = !DILocation(line: 157, column: 33, scope: !116)
!116 = distinct !DILexicalBlock(scope: !112, file: !14, line: 156, column: 47)
!117 = !DILocation(line: 157, column: 31, scope: !116)
!118 = !DILocation(line: 157, column: 53, scope: !116)
!119 = !DILocation(line: 157, column: 45, scope: !116)
!120 = !DILocation(line: 157, column: 15, scope: !116)
!121 = !DILocation(line: 158, column: 5, scope: !116)
!122 = !DILocation(line: 156, column: 43, scope: !112)
!123 = !DILocation(line: 156, column: 5, scope: !112)
!124 = distinct !{!124, !114, !125, !126}
!125 = !DILocation(line: 158, column: 5, scope: !108)
!126 = !{!"llvm.loop.mustprogress"}
!127 = !DILocation(line: 160, column: 5, scope: !94)
!128 = !DILocalVariable(name: "i", scope: !129, file: !14, line: 162, type: !6)
!129 = distinct !DILexicalBlock(scope: !94, file: !14, line: 162, column: 5)
!130 = !DILocation(line: 162, column: 21, scope: !129)
!131 = !DILocation(line: 162, column: 10, scope: !129)
!132 = !DILocation(line: 162, column: 28, scope: !133)
!133 = distinct !DILexicalBlock(scope: !129, file: !14, line: 162, column: 5)
!134 = !DILocation(line: 162, column: 30, scope: !133)
!135 = !DILocation(line: 162, column: 5, scope: !129)
!136 = !DILocation(line: 163, column: 30, scope: !137)
!137 = distinct !DILexicalBlock(scope: !133, file: !14, line: 162, column: 47)
!138 = !DILocation(line: 163, column: 28, scope: !137)
!139 = !DILocation(line: 163, column: 15, scope: !137)
!140 = !DILocation(line: 164, column: 5, scope: !137)
!141 = !DILocation(line: 162, column: 43, scope: !133)
!142 = !DILocation(line: 162, column: 5, scope: !133)
!143 = distinct !{!143, !135, !144, !126}
!144 = !DILocation(line: 164, column: 5, scope: !129)
!145 = !DILocation(line: 171, column: 5, scope: !94)
!146 = !DILocation(line: 172, column: 5, scope: !94)
!147 = !DILocation(line: 174, column: 5, scope: !94)
!148 = distinct !DISubprogram(name: "run", scope: !14, file: !14, line: 123, type: !149, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!149 = !DISubroutineType(types: !150)
!150 = !{!5, !5}
!151 = !DILocalVariable(name: "arg", arg: 1, scope: !148, file: !14, line: 123, type: !5)
!152 = !DILocation(line: 123, column: 11, scope: !148)
!153 = !DILocalVariable(name: "tid", scope: !148, file: !14, line: 125, type: !46)
!154 = !DILocation(line: 125, column: 15, scope: !148)
!155 = !DILocation(line: 125, column: 33, scope: !148)
!156 = !DILocation(line: 125, column: 21, scope: !148)
!157 = !DILocalVariable(name: "i", scope: !158, file: !14, line: 129, type: !97)
!158 = distinct !DILexicalBlock(scope: !148, file: !14, line: 129, column: 5)
!159 = !DILocation(line: 129, column: 14, scope: !158)
!160 = !DILocation(line: 129, column: 10, scope: !158)
!161 = !DILocation(line: 129, column: 21, scope: !162)
!162 = distinct !DILexicalBlock(scope: !158, file: !14, line: 129, column: 5)
!163 = !DILocation(line: 129, column: 23, scope: !162)
!164 = !DILocation(line: 129, column: 28, scope: !162)
!165 = !DILocation(line: 129, column: 31, scope: !162)
!166 = !DILocation(line: 0, scope: !162)
!167 = !DILocation(line: 129, column: 5, scope: !158)
!168 = !DILocalVariable(name: "j", scope: !169, file: !14, line: 133, type: !97)
!169 = distinct !DILexicalBlock(scope: !170, file: !14, line: 133, column: 9)
!170 = distinct !DILexicalBlock(scope: !162, file: !14, line: 129, column: 63)
!171 = !DILocation(line: 133, column: 18, scope: !169)
!172 = !DILocation(line: 133, column: 14, scope: !169)
!173 = !DILocation(line: 133, column: 25, scope: !174)
!174 = distinct !DILexicalBlock(scope: !169, file: !14, line: 133, column: 9)
!175 = !DILocation(line: 133, column: 27, scope: !174)
!176 = !DILocation(line: 133, column: 32, scope: !174)
!177 = !DILocation(line: 133, column: 35, scope: !174)
!178 = !DILocation(line: 0, scope: !174)
!179 = !DILocation(line: 133, column: 9, scope: !169)
!180 = !DILocation(line: 134, column: 21, scope: !181)
!181 = distinct !DILexicalBlock(scope: !174, file: !14, line: 133, column: 67)
!182 = !DILocation(line: 134, column: 13, scope: !181)
!183 = !DILocation(line: 135, column: 13, scope: !181)
!184 = !DILocation(line: 136, column: 9, scope: !181)
!185 = !DILocation(line: 133, column: 63, scope: !174)
!186 = !DILocation(line: 133, column: 9, scope: !174)
!187 = distinct !{!187, !179, !188, !126}
!188 = !DILocation(line: 136, column: 9, scope: !169)
!189 = !DILocalVariable(name: "j", scope: !190, file: !14, line: 137, type: !97)
!190 = distinct !DILexicalBlock(scope: !170, file: !14, line: 137, column: 9)
!191 = !DILocation(line: 137, column: 18, scope: !190)
!192 = !DILocation(line: 137, column: 14, scope: !190)
!193 = !DILocation(line: 137, column: 25, scope: !194)
!194 = distinct !DILexicalBlock(scope: !190, file: !14, line: 137, column: 9)
!195 = !DILocation(line: 137, column: 27, scope: !194)
!196 = !DILocation(line: 137, column: 32, scope: !194)
!197 = !DILocation(line: 137, column: 35, scope: !194)
!198 = !DILocation(line: 0, scope: !194)
!199 = !DILocation(line: 137, column: 9, scope: !190)
!200 = !DILocation(line: 138, column: 21, scope: !201)
!201 = distinct !DILexicalBlock(scope: !194, file: !14, line: 137, column: 67)
!202 = !DILocation(line: 138, column: 13, scope: !201)
!203 = !DILocation(line: 139, column: 9, scope: !201)
!204 = !DILocation(line: 137, column: 63, scope: !194)
!205 = !DILocation(line: 137, column: 9, scope: !194)
!206 = distinct !{!206, !199, !207, !126}
!207 = !DILocation(line: 139, column: 9, scope: !190)
!208 = !DILocation(line: 140, column: 5, scope: !170)
!209 = !DILocation(line: 129, column: 59, scope: !162)
!210 = !DILocation(line: 129, column: 5, scope: !162)
!211 = distinct !{!211, !167, !212, !126}
!212 = !DILocation(line: 140, column: 5, scope: !158)
!213 = !DILocation(line: 141, column: 5, scope: !148)
!214 = distinct !DISubprogram(name: "acquire", scope: !35, file: !35, line: 13, type: !215, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !98)
!215 = !DISubroutineType(types: !216)
!216 = !{null, !46}
!217 = !DILocalVariable(name: "tid", arg: 1, scope: !214, file: !35, line: 13, type: !46)
!218 = !DILocation(line: 13, column: 19, scope: !214)
!219 = !DILocation(line: 15, column: 9, scope: !220)
!220 = distinct !DILexicalBlock(scope: !214, file: !35, line: 15, column: 9)
!221 = !DILocation(line: 15, column: 13, scope: !220)
!222 = !DILocation(line: 15, column: 9, scope: !214)
!223 = !DILocalVariable(name: "acquired", scope: !224, file: !35, line: 17, type: !225)
!224 = distinct !DILexicalBlock(scope: !220, file: !35, line: 15, column: 30)
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !226)
!226 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!227 = !DILocation(line: 17, column: 17, scope: !224)
!228 = !DILocation(line: 17, column: 28, scope: !224)
!229 = !DILocation(line: 18, column: 29, scope: !224)
!230 = !DILocation(line: 18, column: 9, scope: !224)
!231 = !DILocation(line: 22, column: 5, scope: !224)
!232 = !DILocation(line: 23, column: 9, scope: !233)
!233 = distinct !DILexicalBlock(scope: !220, file: !35, line: 22, column: 12)
!234 = !DILocation(line: 25, column: 1, scope: !214)
!235 = distinct !DISubprogram(name: "twalock_tryacquire", scope: !37, file: !37, line: 117, type: !236, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!236 = !DISubroutineType(types: !237)
!237 = !{!225, !238}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!239 = !DILocalVariable(name: "l", arg: 1, scope: !235, file: !37, line: 117, type: !238)
!240 = !DILocation(line: 117, column: 31, scope: !235)
!241 = !DILocalVariable(name: "k", scope: !235, file: !37, line: 119, type: !46)
!242 = !DILocation(line: 119, column: 15, scope: !235)
!243 = !DILocation(line: 119, column: 39, scope: !235)
!244 = !DILocation(line: 119, column: 42, scope: !235)
!245 = !DILocation(line: 119, column: 19, scope: !235)
!246 = !DILocation(line: 120, column: 35, scope: !235)
!247 = !DILocation(line: 120, column: 38, scope: !235)
!248 = !DILocation(line: 120, column: 46, scope: !235)
!249 = !DILocation(line: 120, column: 49, scope: !235)
!250 = !DILocation(line: 120, column: 51, scope: !235)
!251 = !DILocation(line: 120, column: 12, scope: !235)
!252 = !DILocation(line: 120, column: 59, scope: !235)
!253 = !DILocation(line: 120, column: 56, scope: !235)
!254 = !DILocation(line: 120, column: 5, scope: !235)
!255 = distinct !DISubprogram(name: "verification_assume", scope: !256, file: !256, line: 123, type: !257, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!256 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7b349c248d8aa7b62da053a39a09a5cc")
!257 = !DISubroutineType(types: !258)
!258 = !{null, !225}
!259 = !DILocalVariable(name: "condition", arg: 1, scope: !255, file: !256, line: 123, type: !225)
!260 = !DILocation(line: 123, column: 29, scope: !255)
!261 = !DILocation(line: 125, column: 5, scope: !255)
!262 = !DILocation(line: 125, column: 5, scope: !263)
!263 = distinct !DILexicalBlock(scope: !255, file: !256, line: 125, column: 5)
!264 = !DILocation(line: 125, column: 5, scope: !265)
!265 = distinct !DILexicalBlock(scope: !263, file: !256, line: 125, column: 5)
!266 = !DILocation(line: 125, column: 5, scope: !267)
!267 = distinct !DILexicalBlock(scope: !265, file: !256, line: 125, column: 5)
!268 = !DILocation(line: 126, column: 1, scope: !255)
!269 = distinct !DISubprogram(name: "twalock_acquire", scope: !37, file: !37, line: 84, type: !270, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!270 = !DISubroutineType(types: !271)
!271 = !{null, !238}
!272 = !DILocalVariable(name: "l", arg: 1, scope: !269, file: !37, line: 84, type: !238)
!273 = !DILocation(line: 84, column: 28, scope: !269)
!274 = !DILocalVariable(name: "tx", scope: !269, file: !37, line: 86, type: !46)
!275 = !DILocation(line: 86, column: 15, scope: !269)
!276 = !DILocation(line: 86, column: 43, scope: !269)
!277 = !DILocation(line: 86, column: 46, scope: !269)
!278 = !DILocation(line: 86, column: 20, scope: !269)
!279 = !DILocalVariable(name: "dx", scope: !269, file: !37, line: 87, type: !46)
!280 = !DILocation(line: 87, column: 15, scope: !269)
!281 = !DILocation(line: 87, column: 20, scope: !269)
!282 = !DILocation(line: 88, column: 9, scope: !283)
!283 = distinct !DILexicalBlock(scope: !269, file: !37, line: 88, column: 9)
!284 = !DILocation(line: 88, column: 12, scope: !283)
!285 = !DILocation(line: 88, column: 9, scope: !269)
!286 = !DILocation(line: 89, column: 9, scope: !287)
!287 = distinct !DILexicalBlock(scope: !283, file: !37, line: 88, column: 18)
!288 = !DILocation(line: 92, column: 9, scope: !289)
!289 = distinct !DILexicalBlock(scope: !269, file: !37, line: 92, column: 9)
!290 = !DILocation(line: 92, column: 12, scope: !289)
!291 = !DILocation(line: 92, column: 9, scope: !269)
!292 = !DILocation(line: 93, column: 35, scope: !293)
!293 = distinct !DILexicalBlock(scope: !289, file: !37, line: 92, column: 21)
!294 = !DILocation(line: 93, column: 38, scope: !293)
!295 = !DILocation(line: 93, column: 9, scope: !293)
!296 = !DILocation(line: 94, column: 5, scope: !293)
!297 = !DILocation(line: 95, column: 29, scope: !269)
!298 = !DILocation(line: 95, column: 32, scope: !269)
!299 = !DILocation(line: 95, column: 39, scope: !269)
!300 = !DILocation(line: 95, column: 5, scope: !269)
!301 = !DILocation(line: 96, column: 1, scope: !269)
!302 = distinct !DISubprogram(name: "release", scope: !35, file: !35, line: 28, type: !215, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !98)
!303 = !DILocalVariable(name: "tid", arg: 1, scope: !302, file: !35, line: 28, type: !46)
!304 = !DILocation(line: 28, column: 19, scope: !302)
!305 = !DILocation(line: 30, column: 5, scope: !302)
!306 = !DILocation(line: 30, column: 5, scope: !307)
!307 = distinct !DILexicalBlock(scope: !302, file: !35, line: 30, column: 5)
!308 = !DILocation(line: 30, column: 5, scope: !309)
!309 = distinct !DILexicalBlock(scope: !307, file: !35, line: 30, column: 5)
!310 = !DILocation(line: 30, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !309, file: !35, line: 30, column: 5)
!312 = !DILocation(line: 31, column: 5, scope: !302)
!313 = !DILocation(line: 32, column: 1, scope: !302)
!314 = distinct !DISubprogram(name: "twalock_release", scope: !37, file: !37, line: 103, type: !270, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!315 = !DILocalVariable(name: "l", arg: 1, scope: !314, file: !37, line: 103, type: !238)
!316 = !DILocation(line: 103, column: 28, scope: !314)
!317 = !DILocalVariable(name: "k", scope: !314, file: !37, line: 105, type: !46)
!318 = !DILocation(line: 105, column: 15, scope: !314)
!319 = !DILocation(line: 105, column: 39, scope: !314)
!320 = !DILocation(line: 105, column: 42, scope: !314)
!321 = !DILocation(line: 105, column: 19, scope: !314)
!322 = !DILocation(line: 105, column: 49, scope: !314)
!323 = !DILocation(line: 106, column: 26, scope: !314)
!324 = !DILocation(line: 106, column: 29, scope: !314)
!325 = !DILocation(line: 106, column: 36, scope: !314)
!326 = !DILocation(line: 106, column: 5, scope: !314)
!327 = !DILocation(line: 107, column: 23, scope: !314)
!328 = !DILocation(line: 107, column: 5, scope: !314)
!329 = !DILocation(line: 108, column: 1, scope: !314)
!330 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !331, file: !331, line: 86, type: !332, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!331 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!332 = !DISubroutineType(types: !333)
!333 = !{!46, !334}
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !335, size: 64)
!335 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !41)
!336 = !DILocalVariable(name: "a", arg: 1, scope: !330, file: !331, line: 86, type: !334)
!337 = !DILocation(line: 86, column: 39, scope: !330)
!338 = !DILocalVariable(name: "val", scope: !330, file: !331, line: 88, type: !46)
!339 = !DILocation(line: 88, column: 15, scope: !330)
!340 = !DILocation(line: 91, column: 32, scope: !330)
!341 = !DILocation(line: 91, column: 35, scope: !330)
!342 = !DILocation(line: 89, column: 5, scope: !330)
!343 = !{i64 395660}
!344 = !DILocation(line: 93, column: 12, scope: !330)
!345 = !DILocation(line: 93, column: 5, scope: !330)
!346 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !347, file: !347, line: 362, type: !348, scopeLine: 363, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!347 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!348 = !DISubroutineType(types: !349)
!349 = !{!46, !350, !46, !46}
!350 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!351 = !DILocalVariable(name: "a", arg: 1, scope: !346, file: !347, line: 362, type: !350)
!352 = !DILocation(line: 362, column: 36, scope: !346)
!353 = !DILocalVariable(name: "e", arg: 2, scope: !346, file: !347, line: 362, type: !46)
!354 = !DILocation(line: 362, column: 49, scope: !346)
!355 = !DILocalVariable(name: "v", arg: 3, scope: !346, file: !347, line: 362, type: !46)
!356 = !DILocation(line: 362, column: 62, scope: !346)
!357 = !DILocalVariable(name: "oldv", scope: !346, file: !347, line: 364, type: !46)
!358 = !DILocation(line: 364, column: 15, scope: !346)
!359 = !DILocalVariable(name: "tmp", scope: !346, file: !347, line: 365, type: !46)
!360 = !DILocation(line: 365, column: 15, scope: !346)
!361 = !DILocation(line: 376, column: 22, scope: !346)
!362 = !DILocation(line: 376, column: 36, scope: !346)
!363 = !DILocation(line: 376, column: 48, scope: !346)
!364 = !DILocation(line: 376, column: 51, scope: !346)
!365 = !DILocation(line: 366, column: 5, scope: !346)
!366 = !{i64 462619, i64 462653, i64 462668, i64 462700, i64 462734, i64 462754, i64 462796, i64 462825}
!367 = !DILocation(line: 378, column: 12, scope: !346)
!368 = !DILocation(line: 378, column: 5, scope: !346)
!369 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !370, file: !370, line: 2517, type: !371, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!370 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!371 = !DISubroutineType(types: !372)
!372 = !{!46, !350}
!373 = !DILocalVariable(name: "a", arg: 1, scope: !369, file: !370, line: 2517, type: !350)
!374 = !DILocation(line: 2517, column: 36, scope: !369)
!375 = !DILocation(line: 2519, column: 34, scope: !369)
!376 = !DILocation(line: 2519, column: 12, scope: !369)
!377 = !DILocation(line: 2519, column: 5, scope: !369)
!378 = distinct !DISubprogram(name: "_twalock_acquire_slowpath", scope: !37, file: !37, line: 129, type: !379, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!379 = !DISubroutineType(types: !380)
!380 = !{null, !238, !46}
!381 = !DILocalVariable(name: "l", arg: 1, scope: !378, file: !37, line: 129, type: !238)
!382 = !DILocation(line: 129, column: 38, scope: !378)
!383 = !DILocalVariable(name: "t", arg: 2, scope: !378, file: !37, line: 129, type: !46)
!384 = !DILocation(line: 129, column: 51, scope: !378)
!385 = !DILocalVariable(name: "at", scope: !378, file: !37, line: 131, type: !46)
!386 = !DILocation(line: 131, column: 15, scope: !378)
!387 = !DILocation(line: 131, column: 20, scope: !378)
!388 = !DILocalVariable(name: "u", scope: !378, file: !37, line: 132, type: !46)
!389 = !DILocation(line: 132, column: 15, scope: !378)
!390 = !DILocation(line: 132, column: 39, scope: !378)
!391 = !DILocation(line: 132, column: 20, scope: !378)
!392 = !DILocalVariable(name: "k", scope: !378, file: !37, line: 133, type: !46)
!393 = !DILocation(line: 133, column: 15, scope: !378)
!394 = !DILocation(line: 133, column: 40, scope: !378)
!395 = !DILocation(line: 133, column: 43, scope: !378)
!396 = !DILocation(line: 133, column: 20, scope: !378)
!397 = !DILocalVariable(name: "dx", scope: !378, file: !37, line: 134, type: !46)
!398 = !DILocation(line: 134, column: 15, scope: !378)
!399 = !DILocation(line: 134, column: 20, scope: !378)
!400 = !DILocation(line: 136, column: 5, scope: !378)
!401 = !DILocation(line: 136, column: 12, scope: !378)
!402 = !DILocation(line: 136, column: 15, scope: !378)
!403 = !DILocation(line: 137, column: 38, scope: !404)
!404 = distinct !DILexicalBlock(scope: !378, file: !37, line: 136, column: 24)
!405 = !DILocation(line: 137, column: 53, scope: !404)
!406 = !DILocation(line: 137, column: 14, scope: !404)
!407 = !DILocation(line: 137, column: 12, scope: !404)
!408 = !DILocation(line: 138, column: 14, scope: !404)
!409 = !DILocation(line: 138, column: 12, scope: !404)
!410 = distinct !{!410, !400, !411, !126}
!411 = !DILocation(line: 139, column: 5, scope: !378)
!412 = !DILocation(line: 140, column: 1, scope: !378)
!413 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !331, file: !331, line: 620, type: !414, scopeLine: 621, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!414 = !DISubroutineType(types: !415)
!415 = !{!46, !334, !46}
!416 = !DILocalVariable(name: "a", arg: 1, scope: !413, file: !331, line: 620, type: !334)
!417 = !DILocation(line: 620, column: 43, scope: !413)
!418 = !DILocalVariable(name: "v", arg: 2, scope: !413, file: !331, line: 620, type: !46)
!419 = !DILocation(line: 620, column: 56, scope: !413)
!420 = !DILocalVariable(name: "val", scope: !413, file: !331, line: 622, type: !46)
!421 = !DILocation(line: 622, column: 15, scope: !413)
!422 = !DILocation(line: 636, column: 21, scope: !413)
!423 = !DILocation(line: 636, column: 33, scope: !413)
!424 = !DILocation(line: 636, column: 36, scope: !413)
!425 = !DILocation(line: 623, column: 5, scope: !413)
!426 = !{i64 411043, i64 411075, i64 411108, i64 411128, i64 411145, i64 411166, i64 411181, i64 411197, i64 411229, i64 411263, i64 411283}
!427 = !DILocation(line: 638, column: 12, scope: !413)
!428 = !DILocation(line: 638, column: 5, scope: !413)
!429 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !347, file: !347, line: 1389, type: !430, scopeLine: 1390, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!430 = !DISubroutineType(types: !431)
!431 = !{!46, !350, !46}
!432 = !DILocalVariable(name: "a", arg: 1, scope: !429, file: !347, line: 1389, type: !350)
!433 = !DILocation(line: 1389, column: 36, scope: !429)
!434 = !DILocalVariable(name: "v", arg: 2, scope: !429, file: !347, line: 1389, type: !46)
!435 = !DILocation(line: 1389, column: 49, scope: !429)
!436 = !DILocalVariable(name: "oldv", scope: !429, file: !347, line: 1391, type: !46)
!437 = !DILocation(line: 1391, column: 15, scope: !429)
!438 = !DILocalVariable(name: "tmp", scope: !429, file: !347, line: 1392, type: !46)
!439 = !DILocation(line: 1392, column: 15, scope: !429)
!440 = !DILocalVariable(name: "newv", scope: !429, file: !347, line: 1393, type: !46)
!441 = !DILocation(line: 1393, column: 15, scope: !429)
!442 = !DILocation(line: 1394, column: 5, scope: !429)
!443 = !DILocation(line: 1402, column: 19, scope: !429)
!444 = !DILocation(line: 1402, column: 22, scope: !429)
!445 = !{i64 493251, i64 493285, i64 493300, i64 493332, i64 493374, i64 493415}
!446 = !DILocation(line: 1405, column: 12, scope: !429)
!447 = !DILocation(line: 1405, column: 5, scope: !429)
!448 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !331, file: !331, line: 102, type: !332, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!449 = !DILocalVariable(name: "a", arg: 1, scope: !448, file: !331, line: 102, type: !334)
!450 = !DILocation(line: 102, column: 39, scope: !448)
!451 = !DILocalVariable(name: "val", scope: !448, file: !331, line: 104, type: !46)
!452 = !DILocation(line: 104, column: 15, scope: !448)
!453 = !DILocation(line: 107, column: 32, scope: !448)
!454 = !DILocation(line: 107, column: 35, scope: !448)
!455 = !DILocation(line: 105, column: 5, scope: !448)
!456 = !{i64 396162}
!457 = !DILocation(line: 109, column: 12, scope: !448)
!458 = !DILocation(line: 109, column: 5, scope: !448)
!459 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !331, file: !331, line: 664, type: !414, scopeLine: 665, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!460 = !DILocalVariable(name: "a", arg: 1, scope: !459, file: !331, line: 664, type: !334)
!461 = !DILocation(line: 664, column: 44, scope: !459)
!462 = !DILocalVariable(name: "v", arg: 2, scope: !459, file: !331, line: 664, type: !46)
!463 = !DILocation(line: 664, column: 57, scope: !459)
!464 = !DILocalVariable(name: "val", scope: !459, file: !331, line: 666, type: !46)
!465 = !DILocation(line: 666, column: 15, scope: !459)
!466 = !DILocation(line: 680, column: 21, scope: !459)
!467 = !DILocation(line: 680, column: 33, scope: !459)
!468 = !DILocation(line: 680, column: 36, scope: !459)
!469 = !DILocation(line: 667, column: 5, scope: !459)
!470 = !{i64 412200, i64 412232, i64 412265, i64 412285, i64 412302, i64 412323, i64 412338, i64 412354, i64 412386, i64 412420, i64 412440}
!471 = !DILocation(line: 682, column: 12, scope: !459)
!472 = !DILocation(line: 682, column: 5, scope: !459)
!473 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !331, file: !331, line: 228, type: !474, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !350, !46}
!476 = !DILocalVariable(name: "a", arg: 1, scope: !473, file: !331, line: 228, type: !350)
!477 = !DILocation(line: 228, column: 34, scope: !473)
!478 = !DILocalVariable(name: "v", arg: 2, scope: !473, file: !331, line: 228, type: !46)
!479 = !DILocation(line: 228, column: 47, scope: !473)
!480 = !DILocation(line: 232, column: 32, scope: !473)
!481 = !DILocation(line: 232, column: 44, scope: !473)
!482 = !DILocation(line: 232, column: 47, scope: !473)
!483 = !DILocation(line: 230, column: 5, scope: !473)
!484 = !{i64 400076}
!485 = !DILocation(line: 234, column: 1, scope: !473)
!486 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !370, file: !370, line: 2946, type: !487, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!487 = !DISubroutineType(types: !488)
!488 = !{null, !350}
!489 = !DILocalVariable(name: "a", arg: 1, scope: !486, file: !370, line: 2946, type: !350)
!490 = !DILocation(line: 2946, column: 32, scope: !486)
!491 = !DILocation(line: 2948, column: 33, scope: !486)
!492 = !DILocation(line: 2948, column: 11, scope: !486)
!493 = !DILocation(line: 2949, column: 1, scope: !486)
!494 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !370, file: !370, line: 2506, type: !371, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!495 = !DILocalVariable(name: "a", arg: 1, scope: !494, file: !370, line: 2506, type: !350)
!496 = !DILocation(line: 2506, column: 36, scope: !494)
!497 = !DILocation(line: 2508, column: 34, scope: !494)
!498 = !DILocation(line: 2508, column: 12, scope: !494)
!499 = !DILocation(line: 2508, column: 5, scope: !494)
!500 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !347, file: !347, line: 1264, type: !430, scopeLine: 1265, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !98)
!501 = !DILocalVariable(name: "a", arg: 1, scope: !500, file: !347, line: 1264, type: !350)
!502 = !DILocation(line: 1264, column: 36, scope: !500)
!503 = !DILocalVariable(name: "v", arg: 2, scope: !500, file: !347, line: 1264, type: !46)
!504 = !DILocation(line: 1264, column: 49, scope: !500)
!505 = !DILocalVariable(name: "oldv", scope: !500, file: !347, line: 1266, type: !46)
!506 = !DILocation(line: 1266, column: 15, scope: !500)
!507 = !DILocalVariable(name: "tmp", scope: !500, file: !347, line: 1267, type: !46)
!508 = !DILocation(line: 1267, column: 15, scope: !500)
!509 = !DILocalVariable(name: "newv", scope: !500, file: !347, line: 1268, type: !46)
!510 = !DILocation(line: 1268, column: 15, scope: !500)
!511 = !DILocation(line: 1269, column: 5, scope: !500)
!512 = !DILocation(line: 1277, column: 19, scope: !500)
!513 = !DILocation(line: 1277, column: 22, scope: !500)
!514 = !{i64 489453, i64 489487, i64 489502, i64 489534, i64 489576, i64 489618}
!515 = !DILocation(line: 1280, column: 12, scope: !500)
!516 = !DILocation(line: 1280, column: 5, scope: !500)
