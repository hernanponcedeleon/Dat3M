; ModuleID = '/opt/libvsync/test/spinlock/twalock.c'
source_filename = "/opt/libvsync/test/spinlock/twalock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.twalock_s = type { %struct.vatomic32_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }
%struct.twa_counter_s = type { %struct.vatomic32_s, [124 x i8] }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !61
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !12
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !19
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 0)\00", align 1, !dbg !28
@lock = dso_local global %struct.twalock_s zeroinitializer, align 4, !dbg !33
@g_vtwa_array = dso_local global [4096 x %struct.twa_counter_s] zeroinitializer, align 128, !dbg !52

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !71 {
  ret void, !dbg !74
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !75 {
  ret void, !dbg !76
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !77 {
  ret void, !dbg !78
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !79 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !80
  %2 = add i32 %1, 1, !dbg !80
  store i32 %2, ptr @g_cs_x, align 4, !dbg !80
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !81
  %4 = add i32 %3, 1, !dbg !81
  store i32 %4, ptr @g_cs_y, align 4, !dbg !81
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !83 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !84
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !84
  %3 = icmp eq i32 %1, %2, !dbg !84
  br i1 %3, label %4, label %5, !dbg !87

4:                                                ; preds = %0
  br label %6, !dbg !87

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !84
  unreachable, !dbg !84

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !88
  %8 = icmp eq i32 %7, 3, !dbg !88
  br i1 %8, label %9, label %10, !dbg !91

9:                                                ; preds = %6
  br label %11, !dbg !91

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !88
  unreachable, !dbg !88

11:                                               ; preds = %9
  ret void, !dbg !92
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !93 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !98, !DIExpression(), !105)
  call void @init(), !dbg !106
    #dbg_declare(ptr %3, !107, !DIExpression(), !109)
  store i32 0, ptr %3, align 4, !dbg !109
  br label %5, !dbg !110

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !111
  %7 = icmp ult i32 %6, 3, !dbg !113
  br i1 %7, label %8, label %17, !dbg !114

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !115
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !117
  %11 = load i32, ptr %3, align 4, !dbg !118
  %12 = inttoptr i32 %11 to ptr, !dbg !119
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !120
  br label %14, !dbg !121

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !122
  %16 = add i32 %15, 1, !dbg !122
  store i32 %16, ptr %3, align 4, !dbg !122
  br label %5, !dbg !123, !llvm.loop !124

17:                                               ; preds = %5
  call void @post(), !dbg !127
    #dbg_declare(ptr %4, !128, !DIExpression(), !130)
  store i32 0, ptr %4, align 4, !dbg !130
  br label %18, !dbg !131

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !132
  %20 = icmp ult i32 %19, 3, !dbg !134
  br i1 %20, label %21, label %29, !dbg !135

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !136
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !138
  %24 = load i32, ptr %23, align 4, !dbg !138
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !139
  br label %26, !dbg !140

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !141
  %28 = add i32 %27, 1, !dbg !141
  store i32 %28, ptr %4, align 4, !dbg !141
  br label %18, !dbg !142, !llvm.loop !143

29:                                               ; preds = %18
  call void @check(), !dbg !145
  call void @fini(), !dbg !146
  ret i32 0, !dbg !147
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !148 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !151, !DIExpression(), !152)
    #dbg_declare(ptr %3, !153, !DIExpression(), !154)
  %7 = load ptr, ptr %2, align 4, !dbg !155
  %8 = ptrtoint ptr %7 to i32, !dbg !156
  store i32 %8, ptr %3, align 4, !dbg !154
    #dbg_declare(ptr %4, !157, !DIExpression(), !159)
  store i32 0, ptr %4, align 4, !dbg !159
  br label %9, !dbg !160

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !161
  %11 = icmp eq i32 %10, 0, !dbg !163
  br i1 %11, label %21, label %12, !dbg !164

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !165
  %14 = icmp eq i32 %13, 1, !dbg !165
  br i1 %14, label %15, label %19, !dbg !165

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !165
  %17 = add i32 %16, 1, !dbg !165
  %18 = icmp ult i32 %17, 1, !dbg !165
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !166
  br label %21, !dbg !164

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !167

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !168, !DIExpression(), !171)
  store i32 0, ptr %5, align 4, !dbg !171
  br label %24, !dbg !172

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !173
  %26 = icmp eq i32 %25, 0, !dbg !175
  br i1 %26, label %36, label %27, !dbg !176

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !177
  %29 = icmp eq i32 %28, 1, !dbg !177
  br i1 %29, label %30, label %34, !dbg !177

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !177
  %32 = add i32 %31, 1, !dbg !177
  %33 = icmp ult i32 %32, 1, !dbg !177
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !178
  br label %36, !dbg !176

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !179

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !180
  call void @acquire(i32 noundef %39), !dbg !182
  call void @cs(), !dbg !183
  br label %40, !dbg !184

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !185
  %42 = add nsw i32 %41, 1, !dbg !185
  store i32 %42, ptr %5, align 4, !dbg !185
  br label %24, !dbg !186, !llvm.loop !187

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !189, !DIExpression(), !191)
  store i32 0, ptr %6, align 4, !dbg !191
  br label %44, !dbg !192

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !193
  %46 = icmp eq i32 %45, 0, !dbg !195
  br i1 %46, label %56, label %47, !dbg !196

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !197
  %49 = icmp eq i32 %48, 1, !dbg !197
  br i1 %49, label %50, label %54, !dbg !197

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !197
  %52 = add i32 %51, 1, !dbg !197
  %53 = icmp ult i32 %52, 1, !dbg !197
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !198
  br label %56, !dbg !196

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !199

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !200
  call void @release(i32 noundef %59), !dbg !202
  br label %60, !dbg !203

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !204
  %62 = add nsw i32 %61, 1, !dbg !204
  store i32 %62, ptr %6, align 4, !dbg !204
  br label %44, !dbg !205, !llvm.loop !206

63:                                               ; preds = %56
  br label %64, !dbg !208

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !209
  %66 = add nsw i32 %65, 1, !dbg !209
  store i32 %66, ptr %4, align 4, !dbg !209
  br label %9, !dbg !210, !llvm.loop !211

67:                                               ; preds = %21
  ret ptr null, !dbg !213
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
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
  %7 = call zeroext i1 @twalock_tryacquire(ptr noundef @lock), !dbg !228
  %8 = zext i1 %7 to i8, !dbg !227
  store i8 %8, ptr %3, align 1, !dbg !227
  %9 = load i8, ptr %3, align 1, !dbg !229
  %10 = trunc i8 %9 to i1, !dbg !229
  call void @verification_assume(i1 noundef zeroext %10), !dbg !230
  br label %12, !dbg !231

11:                                               ; preds = %1
  call void @twalock_acquire(ptr noundef @lock), !dbg !232
  br label %12

12:                                               ; preds = %11, %6
  ret void, !dbg !234
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @twalock_tryacquire(ptr noundef %0) #0 !dbg !235 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !239, !DIExpression(), !240)
    #dbg_declare(ptr %3, !241, !DIExpression(), !242)
  %4 = load ptr, ptr %2, align 4, !dbg !243
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !244
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !245
  store i32 %6, ptr %3, align 4, !dbg !242
  %7 = load ptr, ptr %2, align 4, !dbg !246
  %8 = getelementptr inbounds %struct.twalock_s, ptr %7, i32 0, i32 0, !dbg !247
  %9 = load i32, ptr %3, align 4, !dbg !248
  %10 = load i32, ptr %3, align 4, !dbg !249
  %11 = add i32 %10, 1, !dbg !250
  %12 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %8, i32 noundef %9, i32 noundef %11), !dbg !251
  %13 = load i32, ptr %3, align 4, !dbg !252
  %14 = icmp eq i32 %12, %13, !dbg !253
  ret i1 %14, !dbg !254
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !255 {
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

; Function Attrs: noinline nounwind optnone
define internal void @twalock_acquire(ptr noundef %0) #0 !dbg !269 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !272, !DIExpression(), !273)
    #dbg_declare(ptr %3, !274, !DIExpression(), !275)
  %5 = load ptr, ptr %2, align 4, !dbg !276
  %6 = getelementptr inbounds %struct.twalock_s, ptr %5, i32 0, i32 0, !dbg !277
  %7 = call i32 @vatomic32_get_inc_rlx(ptr noundef %6), !dbg !278
  store i32 %7, ptr %3, align 4, !dbg !275
    #dbg_declare(ptr %4, !279, !DIExpression(), !280)
  %8 = load i32, ptr %3, align 4, !dbg !281
  %9 = load ptr, ptr %2, align 4, !dbg !281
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
  %20 = load ptr, ptr %2, align 4, !dbg !292
  %21 = load i32, ptr %3, align 4, !dbg !294
  call void @_twalock_acquire_slowpath(ptr noundef %20, i32 noundef %21), !dbg !295
  br label %22, !dbg !296

22:                                               ; preds = %19, %16
  %23 = load ptr, ptr %2, align 4, !dbg !297
  %24 = getelementptr inbounds %struct.twalock_s, ptr %23, i32 0, i32 1, !dbg !298
  %25 = load i32, ptr %3, align 4, !dbg !299
  %26 = call i32 @vatomic32_await_eq_acq(ptr noundef %24, i32 noundef %25), !dbg !300
  br label %27, !dbg !301

27:                                               ; preds = %22, %15
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone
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

; Function Attrs: noinline nounwind optnone
define internal void @twalock_release(ptr noundef %0) #0 !dbg !314 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !315, !DIExpression(), !316)
    #dbg_declare(ptr %3, !317, !DIExpression(), !318)
  %4 = load ptr, ptr %2, align 4, !dbg !319
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !320
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !321
  %7 = add i32 %6, 1, !dbg !322
  store i32 %7, ptr %3, align 4, !dbg !318
  %8 = load ptr, ptr %2, align 4, !dbg !323
  %9 = getelementptr inbounds %struct.twalock_s, ptr %8, i32 0, i32 1, !dbg !324
  %10 = load i32, ptr %3, align 4, !dbg !325
  call void @vatomic32_write_rel(ptr noundef %9, i32 noundef %10), !dbg !326
  %11 = load i32, ptr %3, align 4, !dbg !327
  %12 = add i32 %11, 1, !dbg !327
  %13 = urem i32 %12, 4096, !dbg !327
  %14 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i32 0, i32 %13, !dbg !327
  %15 = getelementptr inbounds %struct.twa_counter_s, ptr %14, i32 0, i32 0, !dbg !327
  call void @vatomic32_inc_rel(ptr noundef %15), !dbg !328
  ret void, !dbg !329
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !330 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !336, !DIExpression(), !337)
    #dbg_declare(ptr %3, !338, !DIExpression(), !339)
  %4 = load ptr, ptr %2, align 4, !dbg !340
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !341
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !342, !srcloc !343
  store i32 %6, ptr %3, align 4, !dbg !342
  %7 = load i32, ptr %3, align 4, !dbg !344
  ret i32 %7, !dbg !345
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !346 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !350, !DIExpression(), !351)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !352, !DIExpression(), !353)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !354, !DIExpression(), !355)
    #dbg_declare(ptr %7, !356, !DIExpression(), !357)
    #dbg_declare(ptr %8, !358, !DIExpression(), !359)
  %9 = load i32, ptr %6, align 4, !dbg !360
  %10 = load i32, ptr %5, align 4, !dbg !361
  %11 = load ptr, ptr %4, align 4, !dbg !362
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !363
  %13 = call { i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !dbg !364, !srcloc !365
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !364
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !364
  store i32 %14, ptr %7, align 4, !dbg !364
  store i32 %15, ptr %8, align 4, !dbg !364
  %16 = load i32, ptr %7, align 4, !dbg !366
  ret i32 %16, !dbg !367
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !368 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !372, !DIExpression(), !373)
  %3 = load ptr, ptr %2, align 4, !dbg !374
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !375
  ret i32 %4, !dbg !376
}

; Function Attrs: noinline nounwind optnone
define internal void @_twalock_acquire_slowpath(ptr noundef %0, i32 noundef %1) #0 !dbg !377 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !380, !DIExpression(), !381)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !382, !DIExpression(), !383)
    #dbg_declare(ptr %5, !384, !DIExpression(), !385)
  %9 = load i32, ptr %4, align 4, !dbg !386
  %10 = urem i32 %9, 4096, !dbg !386
  store i32 %10, ptr %5, align 4, !dbg !385
    #dbg_declare(ptr %6, !387, !DIExpression(), !388)
  %11 = load i32, ptr %5, align 4, !dbg !389
  %12 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i32 0, i32 %11, !dbg !389
  %13 = getelementptr inbounds %struct.twa_counter_s, ptr %12, i32 0, i32 0, !dbg !389
  %14 = call i32 @vatomic32_read_acq(ptr noundef %13), !dbg !390
  store i32 %14, ptr %6, align 4, !dbg !388
    #dbg_declare(ptr %7, !391, !DIExpression(), !392)
  %15 = load ptr, ptr %3, align 4, !dbg !393
  %16 = getelementptr inbounds %struct.twalock_s, ptr %15, i32 0, i32 1, !dbg !394
  %17 = call i32 @vatomic32_read_rlx(ptr noundef %16), !dbg !395
  store i32 %17, ptr %7, align 4, !dbg !392
    #dbg_declare(ptr %8, !396, !DIExpression(), !397)
  %18 = load i32, ptr %4, align 4, !dbg !398
  %19 = load i32, ptr %7, align 4, !dbg !398
  %20 = sub i32 %18, %19, !dbg !398
  store i32 %20, ptr %8, align 4, !dbg !397
  br label %21, !dbg !399

21:                                               ; preds = %24, %2
  %22 = load i32, ptr %8, align 4, !dbg !400
  %23 = icmp ugt i32 %22, 1, !dbg !401
  br i1 %23, label %24, label %35, !dbg !399

24:                                               ; preds = %21
  %25 = load i32, ptr %5, align 4, !dbg !402
  %26 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i32 0, i32 %25, !dbg !402
  %27 = getelementptr inbounds %struct.twa_counter_s, ptr %26, i32 0, i32 0, !dbg !402
  %28 = load i32, ptr %6, align 4, !dbg !404
  %29 = call i32 @vatomic32_await_neq_acq(ptr noundef %27, i32 noundef %28), !dbg !405
  store i32 %29, ptr %6, align 4, !dbg !406
  %30 = load i32, ptr %4, align 4, !dbg !407
  %31 = load ptr, ptr %3, align 4, !dbg !407
  %32 = getelementptr inbounds %struct.twalock_s, ptr %31, i32 0, i32 1, !dbg !407
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32), !dbg !407
  %34 = sub i32 %30, %33, !dbg !407
  store i32 %34, ptr %8, align 4, !dbg !408
  br label %21, !dbg !399, !llvm.loop !409

35:                                               ; preds = %21
  ret void, !dbg !411
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !412 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !415, !DIExpression(), !416)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !417, !DIExpression(), !418)
    #dbg_declare(ptr %5, !419, !DIExpression(), !420)
  %7 = load i32, ptr %4, align 4, !dbg !421
  store i32 %7, ptr %5, align 4, !dbg !420
    #dbg_declare(ptr %6, !422, !DIExpression(), !423)
  store i32 0, ptr %6, align 4, !dbg !423
  br label %8, !dbg !424

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !424
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !424
  store i32 %10, ptr %6, align 4, !dbg !424
  %11 = load i32, ptr %4, align 4, !dbg !424
  %12 = icmp ne i32 %10, %11, !dbg !424
  br i1 %12, label %13, label %15, !dbg !424

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !425, !srcloc !427
  %14 = load i32, ptr %6, align 4, !dbg !428
  store i32 %14, ptr %5, align 4, !dbg !429
  br label %8, !dbg !424, !llvm.loop !430

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !432
  ret i32 %16, !dbg !433
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !434 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !437, !DIExpression(), !438)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !439, !DIExpression(), !440)
    #dbg_declare(ptr %5, !441, !DIExpression(), !442)
    #dbg_declare(ptr %6, !443, !DIExpression(), !444)
    #dbg_declare(ptr %7, !445, !DIExpression(), !446)
  %8 = load i32, ptr %4, align 4, !dbg !447
  %9 = load ptr, ptr %3, align 4, !dbg !448
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !449
  %11 = call { i32, i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Aadd $1, $0, $3\0Astrex $2, $1, $4\0Acmp $2, #0\0Abne 1b\0A \0A", "=&r,=&r,=&r,r,*Q,~{memory},~{cc}"(i32 %8, ptr elementtype(i32) %10) #5, !dbg !450, !srcloc !451
  %12 = extractvalue { i32, i32, i32 } %11, 0, !dbg !450
  %13 = extractvalue { i32, i32, i32 } %11, 1, !dbg !450
  %14 = extractvalue { i32, i32, i32 } %11, 2, !dbg !450
  store i32 %12, ptr %5, align 4, !dbg !450
  store i32 %13, ptr %6, align 4, !dbg !450
  store i32 %14, ptr %7, align 4, !dbg !450
  %15 = load i32, ptr %5, align 4, !dbg !452
  ret i32 %15, !dbg !453
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !454 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !455, !DIExpression(), !456)
    #dbg_declare(ptr %3, !457, !DIExpression(), !458)
  %4 = load ptr, ptr %2, align 4, !dbg !459
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !460
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !461, !srcloc !462
  store i32 %6, ptr %3, align 4, !dbg !461
  %7 = load i32, ptr %3, align 4, !dbg !463
  ret i32 %7, !dbg !464
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !465 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !466, !DIExpression(), !467)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !468, !DIExpression(), !469)
    #dbg_declare(ptr %5, !470, !DIExpression(), !471)
  store i32 0, ptr %5, align 4, !dbg !471
  br label %6, !dbg !472

6:                                                ; preds = %12, %2
  %7 = load ptr, ptr %3, align 4, !dbg !472
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7), !dbg !472
  store i32 %8, ptr %5, align 4, !dbg !472
  %9 = load i32, ptr %5, align 4, !dbg !472
  %10 = load i32, ptr %4, align 4, !dbg !472
  %11 = icmp eq i32 %9, %10, !dbg !472
  br i1 %11, label %12, label %13, !dbg !472

12:                                               ; preds = %6
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !473, !srcloc !475
  br label %6, !dbg !472, !llvm.loop !476

13:                                               ; preds = %6
  %14 = load i32, ptr %5, align 4, !dbg !478
  ret i32 %14, !dbg !479
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !480 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !483, !DIExpression(), !484)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !485, !DIExpression(), !486)
  %5 = load i32, ptr %4, align 4, !dbg !487
  %6 = load ptr, ptr %3, align 4, !dbg !488
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !489
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !490, !srcloc !491
  ret void, !dbg !492
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !493 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !496, !DIExpression(), !497)
  %3 = load ptr, ptr %2, align 4, !dbg !498
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !499
  ret void, !dbg !500
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !501 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !502, !DIExpression(), !503)
  %3 = load ptr, ptr %2, align 4, !dbg !504
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !505
  ret i32 %4, !dbg !506
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !507 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !508, !DIExpression(), !509)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !510, !DIExpression(), !511)
    #dbg_declare(ptr %5, !512, !DIExpression(), !513)
    #dbg_declare(ptr %6, !514, !DIExpression(), !515)
    #dbg_declare(ptr %7, !516, !DIExpression(), !517)
  %8 = load i32, ptr %4, align 4, !dbg !518
  %9 = load ptr, ptr %3, align 4, !dbg !519
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !520
  %11 = call { i32, i32, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Aadd $1, $0, $3\0Astrex $2, $1, $4\0Acmp $2, #0\0Abne 1b\0A \0A", "=&r,=&r,=&r,r,*Q,~{memory},~{cc}"(i32 %8, ptr elementtype(i32) %10) #5, !dbg !521, !srcloc !522
  %12 = extractvalue { i32, i32, i32 } %11, 0, !dbg !521
  %13 = extractvalue { i32, i32, i32 } %11, 1, !dbg !521
  %14 = extractvalue { i32, i32, i32 } %11, 2, !dbg !521
  store i32 %12, ptr %5, align 4, !dbg !521
  store i32 %13, ptr %6, align 4, !dbg !521
  store i32 %14, ptr %7, align 4, !dbg !521
  %15 = load i32, ptr %5, align 4, !dbg !523
  ret i32 %15, !dbg !524
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!63, !64, !65, !66, !67, !68, !69}
!llvm.ident = !{!70}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !14, line: 105, type: !46, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !11, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/twalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "846d5f6ae07ec29117041002a0d05a29")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !{!12, !19, !24, !28, !33, !52, !0, !61}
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
!39 = !{!40, !51}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "ticket", scope: !38, file: !37, line: 54, baseType: !41, size: 32, align: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !42, line: 35, baseType: !43)
!42 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !42, line: 33, size: 32, align: 32, elements: !44)
!44 = !{!45}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !43, file: !42, line: 34, baseType: !46, size: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !47)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !48, line: 26, baseType: !49)
!48 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !50, line: 42, baseType: !10)
!50 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!51 = !DIDerivedType(tag: DW_TAG_member, name: "grant", scope: !38, file: !37, line: 55, baseType: !41, size: 32, align: 32, offset: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_vtwa_array", scope: !2, file: !35, line: 9, type: !54, isLocal: false, isDefinition: true, align: 1024)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 4194304, align: 1024, elements: !59)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "twa_counter_t", file: !37, line: 37, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "twa_counter_s", file: !37, line: 35, size: 1024, align: 1024, elements: !57)
!57 = !{!58}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !56, file: !37, line: 36, baseType: !41, size: 32, align: 32)
!59 = !{!60}
!60 = !DISubrange(count: 4096)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !14, line: 106, type: !46, isLocal: true, isDefinition: true)
!63 = !{i32 7, !"Dwarf Version", i32 5}
!64 = !{i32 2, !"Debug Info Version", i32 3}
!65 = !{i32 1, !"wchar_size", i32 4}
!66 = !{i32 1, !"min_enum_size", i32 4}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"PIE Level", i32 2}
!69 = !{i32 7, !"frame-pointer", i32 2}
!70 = !{!"Debian clang version 19.1.7 (3+b1)"}
!71 = distinct !DISubprogram(name: "init", scope: !14, file: !14, line: 73, type: !72, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DISubroutineType(types: !73)
!73 = !{null}
!74 = !DILocation(line: 75, column: 1, scope: !71)
!75 = distinct !DISubprogram(name: "post", scope: !14, file: !14, line: 82, type: !72, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!76 = !DILocation(line: 84, column: 1, scope: !75)
!77 = distinct !DISubprogram(name: "fini", scope: !14, file: !14, line: 91, type: !72, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 93, column: 1, scope: !77)
!79 = distinct !DISubprogram(name: "cs", scope: !14, file: !14, line: 109, type: !72, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DILocation(line: 111, column: 11, scope: !79)
!81 = !DILocation(line: 112, column: 11, scope: !79)
!82 = !DILocation(line: 113, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "check", scope: !14, file: !14, line: 115, type: !72, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 117, column: 5, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !14, line: 117, column: 5)
!86 = distinct !DILexicalBlock(scope: !83, file: !14, line: 117, column: 5)
!87 = !DILocation(line: 117, column: 5, scope: !86)
!88 = !DILocation(line: 118, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !14, line: 118, column: 5)
!90 = distinct !DILexicalBlock(scope: !83, file: !14, line: 118, column: 5)
!91 = !DILocation(line: 118, column: 5, scope: !90)
!92 = !DILocation(line: 119, column: 1, scope: !83)
!93 = distinct !DISubprogram(name: "main", scope: !14, file: !14, line: 145, type: !94, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!94 = !DISubroutineType(types: !95)
!95 = !{!96}
!96 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!97 = !{}
!98 = !DILocalVariable(name: "t", scope: !93, file: !14, line: 147, type: !99)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 96, elements: !103)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !101, line: 27, baseType: !102)
!101 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!102 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!103 = !{!104}
!104 = !DISubrange(count: 3)
!105 = !DILocation(line: 147, column: 15, scope: !93)
!106 = !DILocation(line: 154, column: 5, scope: !93)
!107 = !DILocalVariable(name: "i", scope: !108, file: !14, line: 156, type: !6)
!108 = distinct !DILexicalBlock(scope: !93, file: !14, line: 156, column: 5)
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
!127 = !DILocation(line: 160, column: 5, scope: !93)
!128 = !DILocalVariable(name: "i", scope: !129, file: !14, line: 162, type: !6)
!129 = distinct !DILexicalBlock(scope: !93, file: !14, line: 162, column: 5)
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
!145 = !DILocation(line: 171, column: 5, scope: !93)
!146 = !DILocation(line: 172, column: 5, scope: !93)
!147 = !DILocation(line: 174, column: 5, scope: !93)
!148 = distinct !DISubprogram(name: "run", scope: !14, file: !14, line: 123, type: !149, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!149 = !DISubroutineType(types: !150)
!150 = !{!5, !5}
!151 = !DILocalVariable(name: "arg", arg: 1, scope: !148, file: !14, line: 123, type: !5)
!152 = !DILocation(line: 123, column: 11, scope: !148)
!153 = !DILocalVariable(name: "tid", scope: !148, file: !14, line: 125, type: !46)
!154 = !DILocation(line: 125, column: 15, scope: !148)
!155 = !DILocation(line: 125, column: 33, scope: !148)
!156 = !DILocation(line: 125, column: 21, scope: !148)
!157 = !DILocalVariable(name: "i", scope: !158, file: !14, line: 129, type: !96)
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
!168 = !DILocalVariable(name: "j", scope: !169, file: !14, line: 133, type: !96)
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
!189 = !DILocalVariable(name: "j", scope: !190, file: !14, line: 137, type: !96)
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
!214 = distinct !DISubprogram(name: "acquire", scope: !35, file: !35, line: 13, type: !215, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!235 = distinct !DISubprogram(name: "twalock_tryacquire", scope: !37, file: !37, line: 117, type: !236, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!236 = !DISubroutineType(types: !237)
!237 = !{!225, !238}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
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
!255 = distinct !DISubprogram(name: "verification_assume", scope: !256, file: !256, line: 123, type: !257, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!269 = distinct !DISubprogram(name: "twalock_acquire", scope: !37, file: !37, line: 84, type: !270, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!302 = distinct !DISubprogram(name: "release", scope: !35, file: !35, line: 28, type: !215, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!314 = distinct !DISubprogram(name: "twalock_release", scope: !37, file: !37, line: 103, type: !270, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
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
!330 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !331, file: !331, line: 93, type: !332, scopeLine: 94, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!331 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!332 = !DISubroutineType(types: !333)
!333 = !{!46, !334}
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !335, size: 32)
!335 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !41)
!336 = !DILocalVariable(name: "a", arg: 1, scope: !330, file: !331, line: 93, type: !334)
!337 = !DILocation(line: 93, column: 39, scope: !330)
!338 = !DILocalVariable(name: "val", scope: !330, file: !331, line: 95, type: !46)
!339 = !DILocation(line: 95, column: 15, scope: !330)
!340 = !DILocation(line: 100, column: 19, scope: !330)
!341 = !DILocation(line: 100, column: 22, scope: !330)
!342 = !DILocation(line: 96, column: 5, scope: !330)
!343 = !{i64 395116, i64 395145}
!344 = !DILocation(line: 102, column: 12, scope: !330)
!345 = !DILocation(line: 102, column: 5, scope: !330)
!346 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !331, file: !331, line: 777, type: !347, scopeLine: 778, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!347 = !DISubroutineType(types: !348)
!348 = !{!46, !349, !46, !46}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!350 = !DILocalVariable(name: "a", arg: 1, scope: !346, file: !331, line: 777, type: !349)
!351 = !DILocation(line: 777, column: 36, scope: !346)
!352 = !DILocalVariable(name: "e", arg: 2, scope: !346, file: !331, line: 777, type: !46)
!353 = !DILocation(line: 777, column: 49, scope: !346)
!354 = !DILocalVariable(name: "v", arg: 3, scope: !346, file: !331, line: 777, type: !46)
!355 = !DILocation(line: 777, column: 62, scope: !346)
!356 = !DILocalVariable(name: "old", scope: !346, file: !331, line: 779, type: !46)
!357 = !DILocation(line: 779, column: 15, scope: !346)
!358 = !DILocalVariable(name: "tmp", scope: !346, file: !331, line: 780, type: !46)
!359 = !DILocation(line: 780, column: 15, scope: !346)
!360 = !DILocation(line: 793, column: 22, scope: !346)
!361 = !DILocation(line: 793, column: 37, scope: !346)
!362 = !DILocation(line: 793, column: 49, scope: !346)
!363 = !DILocation(line: 793, column: 52, scope: !346)
!364 = !DILocation(line: 781, column: 5, scope: !346)
!365 = !{i64 414482, i64 414497, i64 414512, i64 414544, i64 414577, i64 414596, i64 414636, i64 414664, i64 414683, i64 414698}
!366 = !DILocation(line: 795, column: 12, scope: !346)
!367 = !DILocation(line: 795, column: 5, scope: !346)
!368 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !369, file: !369, line: 2517, type: !370, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!369 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!370 = !DISubroutineType(types: !371)
!371 = !{!46, !349}
!372 = !DILocalVariable(name: "a", arg: 1, scope: !368, file: !369, line: 2517, type: !349)
!373 = !DILocation(line: 2517, column: 36, scope: !368)
!374 = !DILocation(line: 2519, column: 34, scope: !368)
!375 = !DILocation(line: 2519, column: 12, scope: !368)
!376 = !DILocation(line: 2519, column: 5, scope: !368)
!377 = distinct !DISubprogram(name: "_twalock_acquire_slowpath", scope: !37, file: !37, line: 129, type: !378, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !238, !46}
!380 = !DILocalVariable(name: "l", arg: 1, scope: !377, file: !37, line: 129, type: !238)
!381 = !DILocation(line: 129, column: 38, scope: !377)
!382 = !DILocalVariable(name: "t", arg: 2, scope: !377, file: !37, line: 129, type: !46)
!383 = !DILocation(line: 129, column: 51, scope: !377)
!384 = !DILocalVariable(name: "at", scope: !377, file: !37, line: 131, type: !46)
!385 = !DILocation(line: 131, column: 15, scope: !377)
!386 = !DILocation(line: 131, column: 20, scope: !377)
!387 = !DILocalVariable(name: "u", scope: !377, file: !37, line: 132, type: !46)
!388 = !DILocation(line: 132, column: 15, scope: !377)
!389 = !DILocation(line: 132, column: 39, scope: !377)
!390 = !DILocation(line: 132, column: 20, scope: !377)
!391 = !DILocalVariable(name: "k", scope: !377, file: !37, line: 133, type: !46)
!392 = !DILocation(line: 133, column: 15, scope: !377)
!393 = !DILocation(line: 133, column: 40, scope: !377)
!394 = !DILocation(line: 133, column: 43, scope: !377)
!395 = !DILocation(line: 133, column: 20, scope: !377)
!396 = !DILocalVariable(name: "dx", scope: !377, file: !37, line: 134, type: !46)
!397 = !DILocation(line: 134, column: 15, scope: !377)
!398 = !DILocation(line: 134, column: 20, scope: !377)
!399 = !DILocation(line: 136, column: 5, scope: !377)
!400 = !DILocation(line: 136, column: 12, scope: !377)
!401 = !DILocation(line: 136, column: 15, scope: !377)
!402 = !DILocation(line: 137, column: 38, scope: !403)
!403 = distinct !DILexicalBlock(scope: !377, file: !37, line: 136, column: 24)
!404 = !DILocation(line: 137, column: 53, scope: !403)
!405 = !DILocation(line: 137, column: 14, scope: !403)
!406 = !DILocation(line: 137, column: 12, scope: !403)
!407 = !DILocation(line: 138, column: 14, scope: !403)
!408 = !DILocation(line: 138, column: 12, scope: !403)
!409 = distinct !{!409, !399, !410, !126}
!410 = !DILocation(line: 139, column: 5, scope: !377)
!411 = !DILocation(line: 140, column: 1, scope: !377)
!412 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !369, file: !369, line: 4390, type: !413, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!413 = !DISubroutineType(types: !414)
!414 = !{!46, !334, !46}
!415 = !DILocalVariable(name: "a", arg: 1, scope: !412, file: !369, line: 4390, type: !334)
!416 = !DILocation(line: 4390, column: 43, scope: !412)
!417 = !DILocalVariable(name: "c", arg: 2, scope: !412, file: !369, line: 4390, type: !46)
!418 = !DILocation(line: 4390, column: 56, scope: !412)
!419 = !DILocalVariable(name: "ret", scope: !412, file: !369, line: 4392, type: !46)
!420 = !DILocation(line: 4392, column: 15, scope: !412)
!421 = !DILocation(line: 4392, column: 21, scope: !412)
!422 = !DILocalVariable(name: "o", scope: !412, file: !369, line: 4393, type: !46)
!423 = !DILocation(line: 4393, column: 15, scope: !412)
!424 = !DILocation(line: 4394, column: 5, scope: !412)
!425 = !DILocation(line: 4395, column: 9, scope: !426)
!426 = distinct !DILexicalBlock(scope: !412, file: !369, line: 4394, column: 52)
!427 = !{i64 2148173576}
!428 = !DILocation(line: 4396, column: 15, scope: !426)
!429 = !DILocation(line: 4396, column: 13, scope: !426)
!430 = distinct !{!430, !424, !431, !126}
!431 = !DILocation(line: 4397, column: 5, scope: !412)
!432 = !DILocation(line: 4398, column: 12, scope: !412)
!433 = !DILocation(line: 4398, column: 5, scope: !412)
!434 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !331, file: !331, line: 1510, type: !435, scopeLine: 1511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!435 = !DISubroutineType(types: !436)
!436 = !{!46, !349, !46}
!437 = !DILocalVariable(name: "a", arg: 1, scope: !434, file: !331, line: 1510, type: !349)
!438 = !DILocation(line: 1510, column: 36, scope: !434)
!439 = !DILocalVariable(name: "v", arg: 2, scope: !434, file: !331, line: 1510, type: !46)
!440 = !DILocation(line: 1510, column: 49, scope: !434)
!441 = !DILocalVariable(name: "oldv", scope: !434, file: !331, line: 1512, type: !46)
!442 = !DILocation(line: 1512, column: 15, scope: !434)
!443 = !DILocalVariable(name: "newv", scope: !434, file: !331, line: 1513, type: !46)
!444 = !DILocation(line: 1513, column: 15, scope: !434)
!445 = !DILocalVariable(name: "tmp", scope: !434, file: !331, line: 1514, type: !46)
!446 = !DILocation(line: 1514, column: 15, scope: !434)
!447 = !DILocation(line: 1525, column: 19, scope: !434)
!448 = !DILocation(line: 1525, column: 31, scope: !434)
!449 = !DILocation(line: 1525, column: 34, scope: !434)
!450 = !DILocation(line: 1515, column: 5, scope: !434)
!451 = !{i64 435580, i64 435595, i64 435610, i64 435642, i64 435681, i64 435721, i64 435748, i64 435767}
!452 = !DILocation(line: 1528, column: 12, scope: !434)
!453 = !DILocation(line: 1528, column: 5, scope: !434)
!454 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !331, file: !331, line: 111, type: !332, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!455 = !DILocalVariable(name: "a", arg: 1, scope: !454, file: !331, line: 111, type: !334)
!456 = !DILocation(line: 111, column: 39, scope: !454)
!457 = !DILocalVariable(name: "val", scope: !454, file: !331, line: 113, type: !46)
!458 = !DILocation(line: 113, column: 15, scope: !454)
!459 = !DILocation(line: 118, column: 19, scope: !454)
!460 = !DILocation(line: 118, column: 22, scope: !454)
!461 = !DILocation(line: 114, column: 5, scope: !454)
!462 = !{i64 395609, i64 395638}
!463 = !DILocation(line: 120, column: 12, scope: !454)
!464 = !DILocation(line: 120, column: 5, scope: !454)
!465 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !369, file: !369, line: 4253, type: !413, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!466 = !DILocalVariable(name: "a", arg: 1, scope: !465, file: !369, line: 4253, type: !334)
!467 = !DILocation(line: 4253, column: 44, scope: !465)
!468 = !DILocalVariable(name: "c", arg: 2, scope: !465, file: !369, line: 4253, type: !46)
!469 = !DILocation(line: 4253, column: 57, scope: !465)
!470 = !DILocalVariable(name: "cur", scope: !465, file: !369, line: 4255, type: !46)
!471 = !DILocation(line: 4255, column: 15, scope: !465)
!472 = !DILocation(line: 4256, column: 5, scope: !465)
!473 = !DILocation(line: 4257, column: 9, scope: !474)
!474 = distinct !DILexicalBlock(scope: !465, file: !369, line: 4256, column: 59)
!475 = !{i64 2148172738}
!476 = distinct !{!476, !472, !477, !126}
!477 = !DILocation(line: 4258, column: 5, scope: !465)
!478 = !DILocation(line: 4259, column: 12, scope: !465)
!479 = !DILocation(line: 4259, column: 5, scope: !465)
!480 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !331, file: !331, line: 254, type: !481, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!481 = !DISubroutineType(types: !482)
!482 = !{null, !349, !46}
!483 = !DILocalVariable(name: "a", arg: 1, scope: !480, file: !331, line: 254, type: !349)
!484 = !DILocation(line: 254, column: 34, scope: !480)
!485 = !DILocalVariable(name: "v", arg: 2, scope: !480, file: !331, line: 254, type: !46)
!486 = !DILocation(line: 254, column: 47, scope: !480)
!487 = !DILocation(line: 261, column: 19, scope: !480)
!488 = !DILocation(line: 261, column: 31, scope: !480)
!489 = !DILocation(line: 261, column: 34, scope: !480)
!490 = !DILocation(line: 256, column: 5, scope: !480)
!491 = !{i64 399463, i64 399485, i64 399512}
!492 = !DILocation(line: 263, column: 1, scope: !480)
!493 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !369, file: !369, line: 2946, type: !494, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!494 = !DISubroutineType(types: !495)
!495 = !{null, !349}
!496 = !DILocalVariable(name: "a", arg: 1, scope: !493, file: !369, line: 2946, type: !349)
!497 = !DILocation(line: 2946, column: 32, scope: !493)
!498 = !DILocation(line: 2948, column: 33, scope: !493)
!499 = !DILocation(line: 2948, column: 11, scope: !493)
!500 = !DILocation(line: 2949, column: 1, scope: !493)
!501 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !369, file: !369, line: 2506, type: !370, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!502 = !DILocalVariable(name: "a", arg: 1, scope: !501, file: !369, line: 2506, type: !349)
!503 = !DILocation(line: 2506, column: 36, scope: !501)
!504 = !DILocation(line: 2508, column: 34, scope: !501)
!505 = !DILocation(line: 2508, column: 12, scope: !501)
!506 = !DILocation(line: 2508, column: 5, scope: !501)
!507 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !331, file: !331, line: 1375, type: !435, scopeLine: 1376, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!508 = !DILocalVariable(name: "a", arg: 1, scope: !507, file: !331, line: 1375, type: !349)
!509 = !DILocation(line: 1375, column: 36, scope: !507)
!510 = !DILocalVariable(name: "v", arg: 2, scope: !507, file: !331, line: 1375, type: !46)
!511 = !DILocation(line: 1375, column: 49, scope: !507)
!512 = !DILocalVariable(name: "oldv", scope: !507, file: !331, line: 1377, type: !46)
!513 = !DILocation(line: 1377, column: 15, scope: !507)
!514 = !DILocalVariable(name: "newv", scope: !507, file: !331, line: 1378, type: !46)
!515 = !DILocation(line: 1378, column: 15, scope: !507)
!516 = !DILocalVariable(name: "tmp", scope: !507, file: !331, line: 1379, type: !46)
!517 = !DILocation(line: 1379, column: 15, scope: !507)
!518 = !DILocation(line: 1390, column: 19, scope: !507)
!519 = !DILocation(line: 1390, column: 31, scope: !507)
!520 = !DILocation(line: 1390, column: 34, scope: !507)
!521 = !DILocation(line: 1380, column: 5, scope: !507)
!522 = !{i64 431740, i64 431762, i64 431777, i64 431809, i64 431848, i64 431888, i64 431915, i64 431934}
!523 = !DILocation(line: 1393, column: 12, scope: !507)
!524 = !DILocation(line: 1393, column: 5, scope: !507)
