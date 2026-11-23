; ModuleID = 'benchmarks/ck/anderson.c'
source_filename = "benchmarks/ck/anderson.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.ck_spinlock_anderson = type { ptr, i32, i32, i32, [44 x i8], i32 }
%struct.ck_spinlock_anderson_thread = type { i32, i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !16
@lock = dso_local global %struct.ck_spinlock_anderson zeroinitializer, align 8, !dbg !36
@slots = dso_local global ptr null, align 8, !dbg !51
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !19
@.str.1 = private unnamed_addr constant [25 x i8] c"benchmarks/ck/anderson.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !30

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !61 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !65, !DIExpression(), !66)
    #dbg_declare(ptr %3, !67, !DIExpression(), !68)
  call void @ck_spinlock_anderson_lock(ptr noundef @lock, ptr noundef %3), !dbg !69
  %4 = load i32, ptr @x, align 4, !dbg !70
  %5 = add nsw i32 %4, 1, !dbg !70
  store i32 %5, ptr @x, align 4, !dbg !70
  %6 = load i32, ptr @y, align 4, !dbg !71
  %7 = add nsw i32 %6, 1, !dbg !71
  store i32 %7, ptr @y, align 4, !dbg !71
  %8 = load ptr, ptr %3, align 8, !dbg !72
  call void @ck_spinlock_anderson_unlock(ptr noundef @lock, ptr noundef %8), !dbg !73
  ret ptr null, !dbg !74
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_anderson_lock(ptr noundef %0, ptr noundef %1) #0 !dbg !75 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !80, !DIExpression(), !81)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !82, !DIExpression(), !83)
    #dbg_declare(ptr %5, !84, !DIExpression(), !85)
    #dbg_declare(ptr %6, !86, !DIExpression(), !87)
    #dbg_declare(ptr %7, !88, !DIExpression(), !89)
  %8 = load ptr, ptr %3, align 8, !dbg !90
  %9 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %8, i32 0, i32 1, !dbg !91
  %10 = load i32, ptr %9, align 8, !dbg !91
  store i32 %10, ptr %7, align 4, !dbg !89
  %11 = load ptr, ptr %3, align 8, !dbg !92
  %12 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %11, i32 0, i32 2, !dbg !94
  %13 = load i32, ptr %12, align 4, !dbg !94
  %14 = icmp ne i32 %13, 0, !dbg !95
  br i1 %14, label %15, label %42, !dbg !96

15:                                               ; preds = %2
  %16 = load ptr, ptr %3, align 8, !dbg !97
  %17 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %16, i32 0, i32 5, !dbg !97
  %18 = call i32 @ck_pr_md_load_uint(ptr noundef %17), !dbg !97
  store i32 %18, ptr %5, align 4, !dbg !99
  br label %19, !dbg !100

19:                                               ; preds = %30, %15
  %20 = load i32, ptr %5, align 4, !dbg !101
  %21 = icmp eq i32 %20, -1, !dbg !104
  br i1 %21, label %22, label %26, !dbg !105

22:                                               ; preds = %19
  %23 = load ptr, ptr %3, align 8, !dbg !106
  %24 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %23, i32 0, i32 2, !dbg !107
  %25 = load i32, ptr %24, align 4, !dbg !107
  store i32 %25, ptr %6, align 4, !dbg !108
  br label %29, !dbg !109

26:                                               ; preds = %19
  %27 = load i32, ptr %5, align 4, !dbg !110
  %28 = add i32 %27, 1, !dbg !111
  store i32 %28, ptr %6, align 4, !dbg !112
  br label %29

29:                                               ; preds = %26, %22
  br label %30, !dbg !113

30:                                               ; preds = %29
  %31 = load ptr, ptr %3, align 8, !dbg !114
  %32 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %31, i32 0, i32 5, !dbg !115
  %33 = load i32, ptr %5, align 4, !dbg !116
  %34 = load i32, ptr %6, align 4, !dbg !117
  %35 = call i1 @ck_pr_cas_uint_value(ptr noundef %32, i32 noundef %33, i32 noundef %34, ptr noundef %5), !dbg !118
  %36 = zext i1 %35 to i32, !dbg !118
  %37 = icmp eq i32 %36, 0, !dbg !119
  br i1 %37, label %19, label %38, !dbg !113, !llvm.loop !120

38:                                               ; preds = %30
  %39 = load i32, ptr %7, align 4, !dbg !123
  %40 = load i32, ptr %5, align 4, !dbg !124
  %41 = urem i32 %40, %39, !dbg !124
  store i32 %41, ptr %5, align 4, !dbg !124
  br label %51, !dbg !125

42:                                               ; preds = %2
  %43 = load ptr, ptr %3, align 8, !dbg !126
  %44 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %43, i32 0, i32 5, !dbg !128
  %45 = call i32 @ck_pr_faa_uint(ptr noundef %44, i32 noundef 1), !dbg !129
  store i32 %45, ptr %5, align 4, !dbg !130
  %46 = load ptr, ptr %3, align 8, !dbg !131
  %47 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %46, i32 0, i32 3, !dbg !132
  %48 = load i32, ptr %47, align 8, !dbg !132
  %49 = load i32, ptr %5, align 4, !dbg !133
  %50 = and i32 %49, %48, !dbg !133
  store i32 %50, ptr %5, align 4, !dbg !133
  br label %51

51:                                               ; preds = %42, %38
  call void @ck_pr_fence_load(), !dbg !134
  br label %52, !dbg !135

52:                                               ; preds = %62, %51
  %53 = load ptr, ptr %3, align 8, !dbg !136
  %54 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %53, i32 0, i32 0, !dbg !136
  %55 = load ptr, ptr %54, align 8, !dbg !136
  %56 = load i32, ptr %5, align 4, !dbg !136
  %57 = zext i32 %56 to i64, !dbg !136
  %58 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %55, i64 %57, !dbg !136
  %59 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %58, i32 0, i32 0, !dbg !136
  %60 = call i32 @ck_pr_md_load_uint(ptr noundef %59), !dbg !136
  %61 = icmp eq i32 %60, 1, !dbg !137
  br i1 %61, label %62, label %63, !dbg !135

62:                                               ; preds = %52
  call void @ck_pr_stall(), !dbg !138
  br label %52, !dbg !135, !llvm.loop !139

63:                                               ; preds = %52
  %64 = load ptr, ptr %3, align 8, !dbg !141
  %65 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %64, i32 0, i32 0, !dbg !141
  %66 = load ptr, ptr %65, align 8, !dbg !141
  %67 = load i32, ptr %5, align 4, !dbg !141
  %68 = zext i32 %67 to i64, !dbg !141
  %69 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %66, i64 %68, !dbg !141
  %70 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %69, i32 0, i32 0, !dbg !141
  call void @ck_pr_md_store_uint(ptr noundef %70, i32 noundef 1), !dbg !141
  call void @ck_pr_fence_lock(), !dbg !142
  %71 = load ptr, ptr %3, align 8, !dbg !143
  %72 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %71, i32 0, i32 0, !dbg !144
  %73 = load ptr, ptr %72, align 8, !dbg !144
  %74 = load i32, ptr %5, align 4, !dbg !145
  %75 = zext i32 %74 to i64, !dbg !146
  %76 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %73, i64 %75, !dbg !146
  %77 = load ptr, ptr %4, align 8, !dbg !147
  store ptr %76, ptr %77, align 8, !dbg !148
  ret void, !dbg !149
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_anderson_unlock(ptr noundef %0, ptr noundef %1) #0 !dbg !150 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !153, !DIExpression(), !154)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !155, !DIExpression(), !156)
    #dbg_declare(ptr %5, !157, !DIExpression(), !158)
  call void @ck_pr_fence_unlock(), !dbg !159
  %6 = load ptr, ptr %3, align 8, !dbg !160
  %7 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %6, i32 0, i32 2, !dbg !162
  %8 = load i32, ptr %7, align 4, !dbg !162
  %9 = icmp eq i32 %8, 0, !dbg !163
  br i1 %9, label %10, label %19, !dbg !164

10:                                               ; preds = %2
  %11 = load ptr, ptr %4, align 8, !dbg !165
  %12 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %11, i32 0, i32 1, !dbg !166
  %13 = load i32, ptr %12, align 4, !dbg !166
  %14 = add i32 %13, 1, !dbg !167
  %15 = load ptr, ptr %3, align 8, !dbg !168
  %16 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %15, i32 0, i32 3, !dbg !169
  %17 = load i32, ptr %16, align 8, !dbg !169
  %18 = and i32 %14, %17, !dbg !170
  store i32 %18, ptr %5, align 4, !dbg !171
  br label %28, !dbg !172

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 8, !dbg !173
  %21 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %20, i32 0, i32 1, !dbg !174
  %22 = load i32, ptr %21, align 4, !dbg !174
  %23 = add i32 %22, 1, !dbg !175
  %24 = load ptr, ptr %3, align 8, !dbg !176
  %25 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %24, i32 0, i32 1, !dbg !177
  %26 = load i32, ptr %25, align 8, !dbg !177
  %27 = urem i32 %23, %26, !dbg !178
  store i32 %27, ptr %5, align 4, !dbg !179
  br label %28

28:                                               ; preds = %19, %10
  %29 = load ptr, ptr %3, align 8, !dbg !180
  %30 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %29, i32 0, i32 0, !dbg !180
  %31 = load ptr, ptr %30, align 8, !dbg !180
  %32 = load i32, ptr %5, align 4, !dbg !180
  %33 = zext i32 %32 to i64, !dbg !180
  %34 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %31, i64 %33, !dbg !180
  %35 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %34, i32 0, i32 0, !dbg !180
  call void @ck_pr_md_store_uint(ptr noundef %35, i32 noundef 0), !dbg !180
  ret void, !dbg !181
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !182 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !185, !DIExpression(), !192)
    #dbg_declare(ptr %3, !193, !DIExpression(), !194)
  %4 = call noalias ptr @malloc(i64 noundef 24) #6, !dbg !195
  store ptr %4, ptr @slots, align 8, !dbg !196
  %5 = load ptr, ptr @slots, align 8, !dbg !197
  %6 = icmp eq ptr %5, null, !dbg !199
  br i1 %6, label %7, label %8, !dbg !200

7:                                                ; preds = %0
  call void @exit(i32 noundef 1) #7, !dbg !201
  unreachable, !dbg !201

8:                                                ; preds = %0
  %9 = load ptr, ptr @slots, align 8, !dbg !203
  call void @ck_spinlock_anderson_init(ptr noundef @lock, ptr noundef %9, i32 noundef 3), !dbg !204
  store i32 0, ptr %3, align 4, !dbg !205
  br label %10, !dbg !207

10:                                               ; preds = %21, %8
  %11 = load i32, ptr %3, align 4, !dbg !208
  %12 = icmp slt i32 %11, 3, !dbg !210
  br i1 %12, label %13, label %24, !dbg !211

13:                                               ; preds = %10
  %14 = load i32, ptr %3, align 4, !dbg !212
  %15 = sext i32 %14 to i64, !dbg !215
  %16 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %15, !dbg !215
  %17 = call i32 @pthread_create(ptr noundef %16, ptr noundef null, ptr noundef @run, ptr noundef null) #8, !dbg !216
  %18 = icmp ne i32 %17, 0, !dbg !217
  br i1 %18, label %19, label %20, !dbg !218

19:                                               ; preds = %13
  call void @exit(i32 noundef 1) #7, !dbg !219
  unreachable, !dbg !219

20:                                               ; preds = %13
  br label %21, !dbg !221

21:                                               ; preds = %20
  %22 = load i32, ptr %3, align 4, !dbg !222
  %23 = add nsw i32 %22, 1, !dbg !222
  store i32 %23, ptr %3, align 4, !dbg !222
  br label %10, !dbg !223, !llvm.loop !224

24:                                               ; preds = %10
  store i32 0, ptr %3, align 4, !dbg !226
  br label %25, !dbg !228

25:                                               ; preds = %37, %24
  %26 = load i32, ptr %3, align 4, !dbg !229
  %27 = icmp slt i32 %26, 3, !dbg !231
  br i1 %27, label %28, label %40, !dbg !232

28:                                               ; preds = %25
  %29 = load i32, ptr %3, align 4, !dbg !233
  %30 = sext i32 %29 to i64, !dbg !236
  %31 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %30, !dbg !236
  %32 = load i64, ptr %31, align 8, !dbg !236
  %33 = call i32 @pthread_join(i64 noundef %32, ptr noundef null), !dbg !237
  %34 = icmp ne i32 %33, 0, !dbg !238
  br i1 %34, label %35, label %36, !dbg !239

35:                                               ; preds = %28
  call void @exit(i32 noundef 1) #7, !dbg !240
  unreachable, !dbg !240

36:                                               ; preds = %28
  br label %37, !dbg !242

37:                                               ; preds = %36
  %38 = load i32, ptr %3, align 4, !dbg !243
  %39 = add nsw i32 %38, 1, !dbg !243
  store i32 %39, ptr %3, align 4, !dbg !243
  br label %25, !dbg !244, !llvm.loop !245

40:                                               ; preds = %25
  %41 = load i32, ptr @x, align 4, !dbg !247
  %42 = icmp eq i32 %41, 3, !dbg !247
  br i1 %42, label %43, label %47, !dbg !247

43:                                               ; preds = %40
  %44 = load i32, ptr @y, align 4, !dbg !247
  %45 = icmp eq i32 %44, 3, !dbg !247
  br i1 %45, label %46, label %47, !dbg !250

46:                                               ; preds = %43
  br label %48, !dbg !250

47:                                               ; preds = %43, %40
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 55, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !247
  unreachable, !dbg !247

48:                                               ; preds = %46
  %49 = load ptr, ptr @slots, align 8, !dbg !251
  call void @free(ptr noundef %49) #8, !dbg !252
  ret i32 0, !dbg !253
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_anderson_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !254 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !257, !DIExpression(), !258)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !259, !DIExpression(), !260)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !261, !DIExpression(), !262)
    #dbg_declare(ptr %7, !263, !DIExpression(), !264)
  %8 = load ptr, ptr %5, align 8, !dbg !265
  %9 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %8, i64 0, !dbg !265
  %10 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %9, i32 0, i32 0, !dbg !266
  store i32 0, ptr %10, align 4, !dbg !267
  %11 = load ptr, ptr %5, align 8, !dbg !268
  %12 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %11, i64 0, !dbg !268
  %13 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %12, i32 0, i32 1, !dbg !269
  store i32 0, ptr %13, align 4, !dbg !270
  store i32 1, ptr %7, align 4, !dbg !271
  br label %14, !dbg !273

14:                                               ; preds = %30, %3
  %15 = load i32, ptr %7, align 4, !dbg !274
  %16 = load i32, ptr %6, align 4, !dbg !276
  %17 = icmp ult i32 %15, %16, !dbg !277
  br i1 %17, label %18, label %33, !dbg !278

18:                                               ; preds = %14
  %19 = load ptr, ptr %5, align 8, !dbg !279
  %20 = load i32, ptr %7, align 4, !dbg !281
  %21 = zext i32 %20 to i64, !dbg !279
  %22 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %19, i64 %21, !dbg !279
  %23 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %22, i32 0, i32 0, !dbg !282
  store i32 1, ptr %23, align 4, !dbg !283
  %24 = load i32, ptr %7, align 4, !dbg !284
  %25 = load ptr, ptr %5, align 8, !dbg !285
  %26 = load i32, ptr %7, align 4, !dbg !286
  %27 = zext i32 %26 to i64, !dbg !285
  %28 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %25, i64 %27, !dbg !285
  %29 = getelementptr inbounds %struct.ck_spinlock_anderson_thread, ptr %28, i32 0, i32 1, !dbg !287
  store i32 %24, ptr %29, align 4, !dbg !288
  br label %30, !dbg !289

30:                                               ; preds = %18
  %31 = load i32, ptr %7, align 4, !dbg !290
  %32 = add i32 %31, 1, !dbg !290
  store i32 %32, ptr %7, align 4, !dbg !290
  br label %14, !dbg !291, !llvm.loop !292

33:                                               ; preds = %14
  %34 = load ptr, ptr %5, align 8, !dbg !294
  %35 = load ptr, ptr %4, align 8, !dbg !295
  %36 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %35, i32 0, i32 0, !dbg !296
  store ptr %34, ptr %36, align 8, !dbg !297
  %37 = load i32, ptr %6, align 4, !dbg !298
  %38 = load ptr, ptr %4, align 8, !dbg !299
  %39 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %38, i32 0, i32 1, !dbg !300
  store i32 %37, ptr %39, align 8, !dbg !301
  %40 = load i32, ptr %6, align 4, !dbg !302
  %41 = sub i32 %40, 1, !dbg !303
  %42 = load ptr, ptr %4, align 8, !dbg !304
  %43 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %42, i32 0, i32 3, !dbg !305
  store i32 %41, ptr %43, align 8, !dbg !306
  %44 = load ptr, ptr %4, align 8, !dbg !307
  %45 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %44, i32 0, i32 5, !dbg !308
  store i32 0, ptr %45, align 8, !dbg !309
  %46 = load i32, ptr %6, align 4, !dbg !310
  %47 = load i32, ptr %6, align 4, !dbg !312
  %48 = sub i32 %47, 1, !dbg !313
  %49 = and i32 %46, %48, !dbg !314
  %50 = icmp ne i32 %49, 0, !dbg !314
  br i1 %50, label %51, label %57, !dbg !315

51:                                               ; preds = %33
  %52 = load i32, ptr %6, align 4, !dbg !316
  %53 = urem i32 -1, %52, !dbg !317
  %54 = add i32 %53, 1, !dbg !318
  %55 = load ptr, ptr %4, align 8, !dbg !319
  %56 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %55, i32 0, i32 2, !dbg !320
  store i32 %54, ptr %56, align 4, !dbg !321
  br label %60, !dbg !319

57:                                               ; preds = %33
  %58 = load ptr, ptr %4, align 8, !dbg !322
  %59 = getelementptr inbounds %struct.ck_spinlock_anderson, ptr %58, i32 0, i32 2, !dbg !323
  store i32 0, ptr %59, align 4, !dbg !324
  br label %60

60:                                               ; preds = %57, %51
  call void @ck_pr_barrier(), !dbg !325
  ret void, !dbg !326
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

declare i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !327 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !333, !DIExpression(), !334)
    #dbg_declare(ptr %3, !335, !DIExpression(), !334)
  store i64 0, ptr %3, align 8, !dbg !334
  %4 = load ptr, ptr %2, align 8, !dbg !334
  %5 = call i64 asm sideeffect "ldr ${0:w}, [$1]\0A", "=r,r,~{memory}"(ptr %4) #8, !dbg !334, !srcloc !337
  store i64 %5, ptr %3, align 8, !dbg !334
  %6 = load i64, ptr %3, align 8, !dbg !334
  %7 = trunc i64 %6 to i32, !dbg !334
  ret i32 %7, !dbg !334
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @ck_pr_cas_uint_value(ptr noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef %3) #0 !dbg !338 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !343, !DIExpression(), !344)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !345, !DIExpression(), !344)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !346, !DIExpression(), !344)
  store ptr %3, ptr %8, align 8
    #dbg_declare(ptr %8, !347, !DIExpression(), !344)
    #dbg_declare(ptr %9, !348, !DIExpression(), !344)
    #dbg_declare(ptr %10, !349, !DIExpression(), !344)
  %11 = load ptr, ptr %5, align 8, !dbg !344
  %12 = load i32, ptr %7, align 4, !dbg !344
  %13 = load i32, ptr %6, align 4, !dbg !344
  %14 = call { i32, i32 } asm sideeffect "1:\0Aldxr ${0:w}, [$2]\0Acmp  ${0:w}, ${4:w}\0Ab.ne 2f\0Astxr ${1:w}, ${3:w}, [$2]\0Acbnz ${1:w}, 1b\0A2:", "=&r,=&r,r,r,r,~{memory},~{cc}"(ptr %11, i32 %12, i32 %13) #8, !dbg !344, !srcloc !350
  %15 = extractvalue { i32, i32 } %14, 0, !dbg !344
  %16 = extractvalue { i32, i32 } %14, 1, !dbg !344
  store i32 %15, ptr %9, align 4, !dbg !344
  store i32 %16, ptr %10, align 4, !dbg !344
  %17 = load i32, ptr %9, align 4, !dbg !344
  %18 = load ptr, ptr %8, align 8, !dbg !344
  store i32 %17, ptr %18, align 4, !dbg !344
  %19 = load i32, ptr %9, align 4, !dbg !344
  %20 = load i32, ptr %6, align 4, !dbg !344
  %21 = icmp eq i32 %19, %20, !dbg !344
  ret i1 %21, !dbg !344
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @ck_pr_faa_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !351 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !354, !DIExpression(), !355)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !356, !DIExpression(), !355)
    #dbg_declare(ptr %5, !357, !DIExpression(), !355)
    #dbg_declare(ptr %6, !358, !DIExpression(), !355)
    #dbg_declare(ptr %7, !359, !DIExpression(), !355)
  %8 = load ptr, ptr %3, align 8, !dbg !355
  %9 = load i32, ptr %4, align 4, !dbg !355
  %10 = call { i32, i32, i32 } asm sideeffect "1:ldxr ${0:w}, [$3]\0Aadd ${1:w}, ${4:w}, ${0:w}\0Astxr ${2:w}, ${1:w}, [$3]\0Acbnz ${2:w}, 1b\0A", "=&r,=&r,=&r,r,r,~{memory},~{cc}"(ptr %8, i32 %9) #8, !dbg !355, !srcloc !360
  %11 = extractvalue { i32, i32, i32 } %10, 0, !dbg !355
  %12 = extractvalue { i32, i32, i32 } %10, 1, !dbg !355
  %13 = extractvalue { i32, i32, i32 } %10, 2, !dbg !355
  store i32 %11, ptr %5, align 4, !dbg !355
  store i32 %12, ptr %6, align 4, !dbg !355
  store i32 %13, ptr %7, align 4, !dbg !355
  %14 = load i32, ptr %5, align 4, !dbg !355
  ret i32 %14, !dbg !355
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_load() #0 !dbg !361 {
  call void @ck_pr_fence_strict_load(), !dbg !365
  ret void, !dbg !365
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !366 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !367, !srcloc !368
  ret void, !dbg !369
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !370 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !373, !DIExpression(), !374)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !375, !DIExpression(), !374)
  %5 = load ptr, ptr %3, align 8, !dbg !374
  %6 = load ptr, ptr %3, align 8, !dbg !374
  %7 = load i32, ptr %4, align 4, !dbg !374
  call void asm sideeffect "str ${2:w}, [$1]", "=*m,r,r,~{memory}"(ptr elementtype(i32) %5, ptr %6, i32 %7) #8, !dbg !374, !srcloc !376
  ret void, !dbg !374
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !377 {
  call void @ck_pr_fence_strict_lock(), !dbg !378
  ret void, !dbg !378
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_load() #0 !dbg !379 {
  call void asm sideeffect "dmb ishld", "r,~{memory}"(i32 0) #8, !dbg !380, !srcloc !381
  ret void, !dbg !380
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !382 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #8, !dbg !383, !srcloc !384
  ret void, !dbg !383
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !385 {
  call void @ck_pr_fence_strict_unlock(), !dbg !386
  ret void, !dbg !386
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !387 {
  call void asm sideeffect "dmb ish", "r,~{memory}"(i32 0) #8, !dbg !388, !srcloc !389
  ret void, !dbg !388
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !390 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !392, !srcloc !393
  ret void, !dbg !394
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!53, !54, !55, !56, !57, !58, !59}
!llvm.ident = !{!60}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 10, type: !18, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !15, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/anderson.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "3e8b6a5b525882d6b2763da0001a63b2")
!4 = !{!5, !6, !12, !14}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_anderson_thread_t", file: !8, line: 45, baseType: !9)
!8 = !DIFile(filename: "ck/include/spinlock/anderson.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6be228a7ecae2c5a8091cfc6ea102208")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_anderson_thread", file: !8, line: 41, size: 64, elements: !10)
!10 = !{!11, !13}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !9, file: !8, line: 42, baseType: !12, size: 32)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !9, file: !8, line: 43, baseType: !12, size: 32, offset: 32)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!15 = !{!0, !16, !19, !25, !30, !36, !51}
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 10, type: !18, isLocal: false, isDefinition: true)
!18 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 55, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 248, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 31)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !3, line: 55, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 200, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 25)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !3, line: 55, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 88, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 11)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 11, type: !38, isLocal: false, isDefinition: true)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_anderson_t", file: !8, line: 55, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_anderson", file: !8, line: 47, size: 576, elements: !40)
!40 = !{!41, !43, !44, !45, !46, !50}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !39, file: !8, line: 48, baseType: !42, size: 64)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !39, file: !8, line: 49, baseType: !12, size: 32, offset: 64)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "wrap", scope: !39, file: !8, line: 50, baseType: !12, size: 32, offset: 96)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "mask", scope: !39, file: !8, line: 51, baseType: !12, size: 32, offset: 128)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !39, file: !8, line: 52, baseType: !47, size: 352, offset: 160)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 352, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 44)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !39, file: !8, line: 53, baseType: !12, size: 32, offset: 512)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "slots", scope: !2, file: !3, line: 12, type: !6, isLocal: false, isDefinition: true)
!53 = !{i32 7, !"Dwarf Version", i32 5}
!54 = !{i32 2, !"Debug Info Version", i32 3}
!55 = !{i32 1, !"wchar_size", i32 4}
!56 = !{i32 8, !"PIC Level", i32 2}
!57 = !{i32 7, !"PIE Level", i32 2}
!58 = !{i32 7, !"uwtable", i32 2}
!59 = !{i32 7, !"frame-pointer", i32 1}
!60 = !{!"Debian clang version 19.1.7 (3+b1)"}
!61 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 14, type: !62, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !64)
!62 = !DISubroutineType(types: !63)
!63 = !{!5, !5}
!64 = !{}
!65 = !DILocalVariable(name: "arg", arg: 1, scope: !61, file: !3, line: 14, type: !5)
!66 = !DILocation(line: 14, column: 17, scope: !61)
!67 = !DILocalVariable(name: "my_slot", scope: !61, file: !3, line: 16, type: !6)
!68 = !DILocation(line: 16, column: 36, scope: !61)
!69 = !DILocation(line: 17, column: 5, scope: !61)
!70 = !DILocation(line: 19, column: 6, scope: !61)
!71 = !DILocation(line: 20, column: 6, scope: !61)
!72 = !DILocation(line: 22, column: 40, scope: !61)
!73 = !DILocation(line: 22, column: 5, scope: !61)
!74 = !DILocation(line: 23, column: 5, scope: !61)
!75 = distinct !DISubprogram(name: "ck_spinlock_anderson_lock", scope: !8, file: !8, line: 103, type: !76, scopeLine: 105, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !64)
!76 = !DISubroutineType(types: !77)
!77 = !{null, !78, !79}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!80 = !DILocalVariable(name: "lock", arg: 1, scope: !75, file: !8, line: 103, type: !78)
!81 = !DILocation(line: 103, column: 56, scope: !75)
!82 = !DILocalVariable(name: "slot", arg: 2, scope: !75, file: !8, line: 104, type: !79)
!83 = !DILocation(line: 104, column: 42, scope: !75)
!84 = !DILocalVariable(name: "position", scope: !75, file: !8, line: 106, type: !12)
!85 = !DILocation(line: 106, column: 15, scope: !75)
!86 = !DILocalVariable(name: "next", scope: !75, file: !8, line: 106, type: !12)
!87 = !DILocation(line: 106, column: 25, scope: !75)
!88 = !DILocalVariable(name: "count", scope: !75, file: !8, line: 107, type: !12)
!89 = !DILocation(line: 107, column: 15, scope: !75)
!90 = !DILocation(line: 107, column: 23, scope: !75)
!91 = !DILocation(line: 107, column: 29, scope: !75)
!92 = !DILocation(line: 114, column: 6, scope: !93)
!93 = distinct !DILexicalBlock(scope: !75, file: !8, line: 114, column: 6)
!94 = !DILocation(line: 114, column: 12, scope: !93)
!95 = !DILocation(line: 114, column: 17, scope: !93)
!96 = !DILocation(line: 114, column: 6, scope: !75)
!97 = !DILocation(line: 115, column: 14, scope: !98)
!98 = distinct !DILexicalBlock(scope: !93, file: !8, line: 114, column: 23)
!99 = !DILocation(line: 115, column: 12, scope: !98)
!100 = !DILocation(line: 117, column: 3, scope: !98)
!101 = !DILocation(line: 118, column: 8, scope: !102)
!102 = distinct !DILexicalBlock(scope: !103, file: !8, line: 118, column: 8)
!103 = distinct !DILexicalBlock(scope: !98, file: !8, line: 117, column: 6)
!104 = !DILocation(line: 118, column: 17, scope: !102)
!105 = !DILocation(line: 118, column: 8, scope: !103)
!106 = !DILocation(line: 119, column: 12, scope: !102)
!107 = !DILocation(line: 119, column: 18, scope: !102)
!108 = !DILocation(line: 119, column: 10, scope: !102)
!109 = !DILocation(line: 119, column: 5, scope: !102)
!110 = !DILocation(line: 121, column: 12, scope: !102)
!111 = !DILocation(line: 121, column: 21, scope: !102)
!112 = !DILocation(line: 121, column: 10, scope: !102)
!113 = !DILocation(line: 122, column: 3, scope: !103)
!114 = !DILocation(line: 122, column: 34, scope: !98)
!115 = !DILocation(line: 122, column: 40, scope: !98)
!116 = !DILocation(line: 122, column: 46, scope: !98)
!117 = !DILocation(line: 123, column: 12, scope: !98)
!118 = !DILocation(line: 122, column: 12, scope: !98)
!119 = !DILocation(line: 123, column: 29, scope: !98)
!120 = distinct !{!120, !100, !121, !122}
!121 = !DILocation(line: 123, column: 37, scope: !98)
!122 = !{!"llvm.loop.mustprogress"}
!123 = !DILocation(line: 125, column: 15, scope: !98)
!124 = !DILocation(line: 125, column: 12, scope: !98)
!125 = !DILocation(line: 126, column: 2, scope: !98)
!126 = !DILocation(line: 127, column: 30, scope: !127)
!127 = distinct !DILexicalBlock(scope: !93, file: !8, line: 126, column: 9)
!128 = !DILocation(line: 127, column: 36, scope: !127)
!129 = !DILocation(line: 127, column: 14, scope: !127)
!130 = !DILocation(line: 127, column: 12, scope: !127)
!131 = !DILocation(line: 128, column: 15, scope: !127)
!132 = !DILocation(line: 128, column: 21, scope: !127)
!133 = !DILocation(line: 128, column: 12, scope: !127)
!134 = !DILocation(line: 132, column: 2, scope: !75)
!135 = !DILocation(line: 138, column: 2, scope: !75)
!136 = !DILocation(line: 138, column: 9, scope: !75)
!137 = !DILocation(line: 138, column: 56, scope: !75)
!138 = !DILocation(line: 139, column: 3, scope: !75)
!139 = distinct !{!139, !135, !140, !122}
!140 = !DILocation(line: 139, column: 15, scope: !75)
!141 = !DILocation(line: 142, column: 2, scope: !75)
!142 = !DILocation(line: 143, column: 2, scope: !75)
!143 = !DILocation(line: 145, column: 10, scope: !75)
!144 = !DILocation(line: 145, column: 16, scope: !75)
!145 = !DILocation(line: 145, column: 24, scope: !75)
!146 = !DILocation(line: 145, column: 22, scope: !75)
!147 = !DILocation(line: 145, column: 3, scope: !75)
!148 = !DILocation(line: 145, column: 8, scope: !75)
!149 = !DILocation(line: 146, column: 2, scope: !75)
!150 = distinct !DISubprogram(name: "ck_spinlock_anderson_unlock", scope: !8, file: !8, line: 150, type: !151, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !64)
!151 = !DISubroutineType(types: !152)
!152 = !{null, !78, !42}
!153 = !DILocalVariable(name: "lock", arg: 1, scope: !150, file: !8, line: 150, type: !78)
!154 = !DILocation(line: 150, column: 58, scope: !150)
!155 = !DILocalVariable(name: "slot", arg: 2, scope: !150, file: !8, line: 151, type: !42)
!156 = !DILocation(line: 151, column: 41, scope: !150)
!157 = !DILocalVariable(name: "position", scope: !150, file: !8, line: 153, type: !12)
!158 = !DILocation(line: 153, column: 15, scope: !150)
!159 = !DILocation(line: 155, column: 2, scope: !150)
!160 = !DILocation(line: 158, column: 6, scope: !161)
!161 = distinct !DILexicalBlock(scope: !150, file: !8, line: 158, column: 6)
!162 = !DILocation(line: 158, column: 12, scope: !161)
!163 = !DILocation(line: 158, column: 17, scope: !161)
!164 = !DILocation(line: 158, column: 6, scope: !150)
!165 = !DILocation(line: 159, column: 15, scope: !161)
!166 = !DILocation(line: 159, column: 21, scope: !161)
!167 = !DILocation(line: 159, column: 30, scope: !161)
!168 = !DILocation(line: 159, column: 37, scope: !161)
!169 = !DILocation(line: 159, column: 43, scope: !161)
!170 = !DILocation(line: 159, column: 35, scope: !161)
!171 = !DILocation(line: 159, column: 12, scope: !161)
!172 = !DILocation(line: 159, column: 3, scope: !161)
!173 = !DILocation(line: 161, column: 15, scope: !161)
!174 = !DILocation(line: 161, column: 21, scope: !161)
!175 = !DILocation(line: 161, column: 30, scope: !161)
!176 = !DILocation(line: 161, column: 37, scope: !161)
!177 = !DILocation(line: 161, column: 43, scope: !161)
!178 = !DILocation(line: 161, column: 35, scope: !161)
!179 = !DILocation(line: 161, column: 12, scope: !161)
!180 = !DILocation(line: 163, column: 2, scope: !150)
!181 = !DILocation(line: 164, column: 2, scope: !150)
!182 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 26, type: !183, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !64)
!183 = !DISubroutineType(types: !184)
!184 = !{!18}
!185 = !DILocalVariable(name: "threads", scope: !182, file: !3, line: 28, type: !186)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 192, elements: !190)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !188, line: 27, baseType: !189)
!188 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!189 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!190 = !{!191}
!191 = !DISubrange(count: 3)
!192 = !DILocation(line: 28, column: 15, scope: !182)
!193 = !DILocalVariable(name: "i", scope: !182, file: !3, line: 29, type: !18)
!194 = !DILocation(line: 29, column: 9, scope: !182)
!195 = !DILocation(line: 31, column: 46, scope: !182)
!196 = !DILocation(line: 31, column: 11, scope: !182)
!197 = !DILocation(line: 32, column: 9, scope: !198)
!198 = distinct !DILexicalBlock(scope: !182, file: !3, line: 32, column: 9)
!199 = !DILocation(line: 32, column: 15, scope: !198)
!200 = !DILocation(line: 32, column: 9, scope: !182)
!201 = !DILocation(line: 34, column: 9, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !3, line: 33, column: 5)
!203 = !DILocation(line: 37, column: 38, scope: !182)
!204 = !DILocation(line: 37, column: 5, scope: !182)
!205 = !DILocation(line: 39, column: 12, scope: !206)
!206 = distinct !DILexicalBlock(scope: !182, file: !3, line: 39, column: 5)
!207 = !DILocation(line: 39, column: 10, scope: !206)
!208 = !DILocation(line: 39, column: 17, scope: !209)
!209 = distinct !DILexicalBlock(scope: !206, file: !3, line: 39, column: 5)
!210 = !DILocation(line: 39, column: 19, scope: !209)
!211 = !DILocation(line: 39, column: 5, scope: !206)
!212 = !DILocation(line: 41, column: 37, scope: !213)
!213 = distinct !DILexicalBlock(scope: !214, file: !3, line: 41, column: 13)
!214 = distinct !DILexicalBlock(scope: !209, file: !3, line: 40, column: 5)
!215 = !DILocation(line: 41, column: 29, scope: !213)
!216 = !DILocation(line: 41, column: 13, scope: !213)
!217 = !DILocation(line: 41, column: 58, scope: !213)
!218 = !DILocation(line: 41, column: 13, scope: !214)
!219 = !DILocation(line: 43, column: 13, scope: !220)
!220 = distinct !DILexicalBlock(scope: !213, file: !3, line: 42, column: 9)
!221 = !DILocation(line: 45, column: 5, scope: !214)
!222 = !DILocation(line: 39, column: 32, scope: !209)
!223 = !DILocation(line: 39, column: 5, scope: !209)
!224 = distinct !{!224, !211, !225, !122}
!225 = !DILocation(line: 45, column: 5, scope: !206)
!226 = !DILocation(line: 47, column: 12, scope: !227)
!227 = distinct !DILexicalBlock(scope: !182, file: !3, line: 47, column: 5)
!228 = !DILocation(line: 47, column: 10, scope: !227)
!229 = !DILocation(line: 47, column: 17, scope: !230)
!230 = distinct !DILexicalBlock(scope: !227, file: !3, line: 47, column: 5)
!231 = !DILocation(line: 47, column: 19, scope: !230)
!232 = !DILocation(line: 47, column: 5, scope: !227)
!233 = !DILocation(line: 49, column: 34, scope: !234)
!234 = distinct !DILexicalBlock(scope: !235, file: !3, line: 49, column: 13)
!235 = distinct !DILexicalBlock(scope: !230, file: !3, line: 48, column: 5)
!236 = !DILocation(line: 49, column: 26, scope: !234)
!237 = !DILocation(line: 49, column: 13, scope: !234)
!238 = !DILocation(line: 49, column: 44, scope: !234)
!239 = !DILocation(line: 49, column: 13, scope: !235)
!240 = !DILocation(line: 51, column: 13, scope: !241)
!241 = distinct !DILexicalBlock(scope: !234, file: !3, line: 50, column: 9)
!242 = !DILocation(line: 53, column: 5, scope: !235)
!243 = !DILocation(line: 47, column: 32, scope: !230)
!244 = !DILocation(line: 47, column: 5, scope: !230)
!245 = distinct !{!245, !232, !246, !122}
!246 = !DILocation(line: 53, column: 5, scope: !227)
!247 = !DILocation(line: 55, column: 5, scope: !248)
!248 = distinct !DILexicalBlock(scope: !249, file: !3, line: 55, column: 5)
!249 = distinct !DILexicalBlock(scope: !182, file: !3, line: 55, column: 5)
!250 = !DILocation(line: 55, column: 5, scope: !249)
!251 = !DILocation(line: 57, column: 10, scope: !182)
!252 = !DILocation(line: 57, column: 5, scope: !182)
!253 = !DILocation(line: 59, column: 5, scope: !182)
!254 = distinct !DISubprogram(name: "ck_spinlock_anderson_init", scope: !8, file: !8, line: 58, type: !255, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !64)
!255 = !DISubroutineType(types: !256)
!256 = !{null, !78, !42, !12}
!257 = !DILocalVariable(name: "lock", arg: 1, scope: !254, file: !8, line: 58, type: !78)
!258 = !DILocation(line: 58, column: 56, scope: !254)
!259 = !DILocalVariable(name: "slots", arg: 2, scope: !254, file: !8, line: 59, type: !42)
!260 = !DILocation(line: 59, column: 41, scope: !254)
!261 = !DILocalVariable(name: "count", arg: 3, scope: !254, file: !8, line: 60, type: !12)
!262 = !DILocation(line: 60, column: 18, scope: !254)
!263 = !DILocalVariable(name: "i", scope: !254, file: !8, line: 62, type: !12)
!264 = !DILocation(line: 62, column: 15, scope: !254)
!265 = !DILocation(line: 64, column: 2, scope: !254)
!266 = !DILocation(line: 64, column: 11, scope: !254)
!267 = !DILocation(line: 64, column: 18, scope: !254)
!268 = !DILocation(line: 65, column: 2, scope: !254)
!269 = !DILocation(line: 65, column: 11, scope: !254)
!270 = !DILocation(line: 65, column: 20, scope: !254)
!271 = !DILocation(line: 66, column: 9, scope: !272)
!272 = distinct !DILexicalBlock(scope: !254, file: !8, line: 66, column: 2)
!273 = !DILocation(line: 66, column: 7, scope: !272)
!274 = !DILocation(line: 66, column: 14, scope: !275)
!275 = distinct !DILexicalBlock(scope: !272, file: !8, line: 66, column: 2)
!276 = !DILocation(line: 66, column: 18, scope: !275)
!277 = !DILocation(line: 66, column: 16, scope: !275)
!278 = !DILocation(line: 66, column: 2, scope: !272)
!279 = !DILocation(line: 67, column: 3, scope: !280)
!280 = distinct !DILexicalBlock(scope: !275, file: !8, line: 66, column: 30)
!281 = !DILocation(line: 67, column: 9, scope: !280)
!282 = !DILocation(line: 67, column: 12, scope: !280)
!283 = !DILocation(line: 67, column: 19, scope: !280)
!284 = !DILocation(line: 68, column: 23, scope: !280)
!285 = !DILocation(line: 68, column: 3, scope: !280)
!286 = !DILocation(line: 68, column: 9, scope: !280)
!287 = !DILocation(line: 68, column: 12, scope: !280)
!288 = !DILocation(line: 68, column: 21, scope: !280)
!289 = !DILocation(line: 69, column: 2, scope: !280)
!290 = !DILocation(line: 66, column: 26, scope: !275)
!291 = !DILocation(line: 66, column: 2, scope: !275)
!292 = distinct !{!292, !278, !293, !122}
!293 = !DILocation(line: 69, column: 2, scope: !272)
!294 = !DILocation(line: 71, column: 16, scope: !254)
!295 = !DILocation(line: 71, column: 2, scope: !254)
!296 = !DILocation(line: 71, column: 8, scope: !254)
!297 = !DILocation(line: 71, column: 14, scope: !254)
!298 = !DILocation(line: 72, column: 16, scope: !254)
!299 = !DILocation(line: 72, column: 2, scope: !254)
!300 = !DILocation(line: 72, column: 8, scope: !254)
!301 = !DILocation(line: 72, column: 14, scope: !254)
!302 = !DILocation(line: 73, column: 15, scope: !254)
!303 = !DILocation(line: 73, column: 21, scope: !254)
!304 = !DILocation(line: 73, column: 2, scope: !254)
!305 = !DILocation(line: 73, column: 8, scope: !254)
!306 = !DILocation(line: 73, column: 13, scope: !254)
!307 = !DILocation(line: 74, column: 2, scope: !254)
!308 = !DILocation(line: 74, column: 8, scope: !254)
!309 = !DILocation(line: 74, column: 13, scope: !254)
!310 = !DILocation(line: 81, column: 6, scope: !311)
!311 = distinct !DILexicalBlock(scope: !254, file: !8, line: 81, column: 6)
!312 = !DILocation(line: 81, column: 15, scope: !311)
!313 = !DILocation(line: 81, column: 21, scope: !311)
!314 = !DILocation(line: 81, column: 12, scope: !311)
!315 = !DILocation(line: 81, column: 6, scope: !254)
!316 = !DILocation(line: 82, column: 28, scope: !311)
!317 = !DILocation(line: 82, column: 26, scope: !311)
!318 = !DILocation(line: 82, column: 35, scope: !311)
!319 = !DILocation(line: 82, column: 3, scope: !311)
!320 = !DILocation(line: 82, column: 9, scope: !311)
!321 = !DILocation(line: 82, column: 14, scope: !311)
!322 = !DILocation(line: 84, column: 3, scope: !311)
!323 = !DILocation(line: 84, column: 9, scope: !311)
!324 = !DILocation(line: 84, column: 14, scope: !311)
!325 = !DILocation(line: 86, column: 2, scope: !254)
!326 = !DILocation(line: 87, column: 2, scope: !254)
!327 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !328, file: !328, line: 123, type: !329, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !64)
!328 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "541343f389e38ab223846ef61e08c7c6")
!329 = !DISubroutineType(types: !330)
!330 = !{!12, !331}
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !332, size: 64)
!332 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!333 = !DILocalVariable(name: "target", arg: 1, scope: !327, file: !328, line: 123, type: !331)
!334 = !DILocation(line: 123, column: 1, scope: !327)
!335 = !DILocalVariable(name: "r", scope: !327, file: !328, line: 123, type: !336)
!336 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!337 = !{i64 2147722698}
!338 = distinct !DISubprogram(name: "ck_pr_cas_uint_value", scope: !339, file: !339, line: 152, type: !340, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !64)
!339 = !DIFile(filename: "ck/include/gcc/aarch64/ck_pr_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "160d18a1868c18992404828503f926eb")
!340 = !DISubroutineType(types: !341)
!341 = !{!342, !14, !12, !12, !14}
!342 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!343 = !DILocalVariable(name: "target", arg: 1, scope: !338, file: !339, line: 152, type: !14)
!344 = !DILocation(line: 152, column: 1, scope: !338)
!345 = !DILocalVariable(name: "compare", arg: 2, scope: !338, file: !339, line: 152, type: !12)
!346 = !DILocalVariable(name: "set", arg: 3, scope: !338, file: !339, line: 152, type: !12)
!347 = !DILocalVariable(name: "value", arg: 4, scope: !338, file: !339, line: 152, type: !14)
!348 = !DILocalVariable(name: "previous", scope: !338, file: !339, line: 152, type: !12)
!349 = !DILocalVariable(name: "tmp", scope: !338, file: !339, line: 152, type: !12)
!350 = !{i64 2147751184, i64 2147751234, i64 2147751301, i64 2147751367, i64 2147751420, i64 2147751492, i64 2147751550}
!351 = distinct !DISubprogram(name: "ck_pr_faa_uint", scope: !339, file: !339, line: 343, type: !352, scopeLine: 343, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !64)
!352 = !DISubroutineType(types: !353)
!353 = !{!12, !14, !12}
!354 = !DILocalVariable(name: "target", arg: 1, scope: !351, file: !339, line: 343, type: !14)
!355 = !DILocation(line: 343, column: 1, scope: !351)
!356 = !DILocalVariable(name: "delta", arg: 2, scope: !351, file: !339, line: 343, type: !12)
!357 = !DILocalVariable(name: "previous", scope: !351, file: !339, line: 343, type: !12)
!358 = !DILocalVariable(name: "r", scope: !351, file: !339, line: 343, type: !12)
!359 = !DILocalVariable(name: "tmp", scope: !351, file: !339, line: 343, type: !12)
!360 = !{i64 2147846336, i64 2147846448, i64 2147846510, i64 2147846578}
!361 = distinct !DISubprogram(name: "ck_pr_fence_load", scope: !362, file: !362, line: 116, type: !363, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!362 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!363 = !DISubroutineType(types: !364)
!364 = !{null}
!365 = !DILocation(line: 116, column: 1, scope: !361)
!366 = distinct !DISubprogram(name: "ck_pr_stall", scope: !328, file: !328, line: 50, type: !363, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!367 = !DILocation(line: 53, column: 2, scope: !366)
!368 = !{i64 223920}
!369 = !DILocation(line: 54, column: 2, scope: !366)
!370 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !328, file: !328, line: 168, type: !371, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !64)
!371 = !DISubroutineType(types: !372)
!372 = !{null, !14, !12}
!373 = !DILocalVariable(name: "target", arg: 1, scope: !370, file: !328, line: 168, type: !14)
!374 = !DILocation(line: 168, column: 1, scope: !370)
!375 = !DILocalVariable(name: "v", arg: 2, scope: !370, file: !328, line: 168, type: !12)
!376 = !{i64 2147726385}
!377 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !362, file: !362, line: 122, type: !363, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!378 = !DILocation(line: 122, column: 1, scope: !377)
!379 = distinct !DISubprogram(name: "ck_pr_fence_strict_load", scope: !328, file: !328, line: 75, type: !363, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!380 = !DILocation(line: 75, column: 1, scope: !379)
!381 = !{i64 2147718656}
!382 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !328, file: !328, line: 81, type: !363, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!383 = !DILocation(line: 81, column: 1, scope: !382)
!384 = !{i64 2147720220}
!385 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !362, file: !362, line: 123, type: !363, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!386 = !DILocation(line: 123, column: 1, scope: !385)
!387 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !328, file: !328, line: 82, type: !363, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!388 = !DILocation(line: 82, column: 1, scope: !387)
!389 = !{i64 2147720477}
!390 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !391, file: !391, line: 37, type: !363, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!391 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!392 = !DILocation(line: 40, column: 2, scope: !390)
!393 = !{i64 377646}
!394 = !DILocation(line: 41, column: 2, scope: !390)
