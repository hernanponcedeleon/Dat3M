; ModuleID = 'benchmarks/ck/ticketlock.c'
source_filename = "benchmarks/ck/ticketlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.ck_spinlock_ticket = type { i32, i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !15
@ticket_lock = dso_local global ptr null, align 4, !dbg !35
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [27 x i8] c"benchmarks/ck/ticketlock.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !29

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 !dbg !45 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !49, !DIExpression(), !50)
  %3 = load ptr, ptr @ticket_lock, align 4, !dbg !51
  call void @ck_spinlock_ticket_lock(ptr noundef %3), !dbg !52
  %4 = load i32, ptr @x, align 4, !dbg !53
  %5 = add nsw i32 %4, 1, !dbg !53
  store i32 %5, ptr @x, align 4, !dbg !53
  %6 = load i32, ptr @y, align 4, !dbg !54
  %7 = add nsw i32 %6, 1, !dbg !54
  store i32 %7, ptr @y, align 4, !dbg !54
  %8 = load ptr, ptr @ticket_lock, align 4, !dbg !55
  call void @ck_spinlock_ticket_unlock(ptr noundef %8), !dbg !56
  ret ptr null, !dbg !57
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_ticket_lock(ptr noundef %0) #0 !dbg !58 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !62, !DIExpression(), !63)
    #dbg_declare(ptr %3, !64, !DIExpression(), !65)
  %4 = load ptr, ptr %2, align 4, !dbg !66
  %5 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %4, i32 0, i32 0, !dbg !67
  %6 = call i32 @ck_pr_faa_uint(ptr noundef %5, i32 noundef 1), !dbg !68
  store i32 %6, ptr %3, align 4, !dbg !69
  br label %7, !dbg !70

7:                                                ; preds = %13, %1
  %8 = load ptr, ptr %2, align 4, !dbg !71
  %9 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %8, i32 0, i32 1, !dbg !71
  %10 = call i32 @ck_pr_md_load_uint(ptr noundef %9), !dbg !71
  %11 = load i32, ptr %3, align 4, !dbg !72
  %12 = icmp ne i32 %10, %11, !dbg !73
  br i1 %12, label %13, label %14, !dbg !70

13:                                               ; preds = %7
  call void @ck_pr_stall(), !dbg !74
  br label %7, !dbg !70, !llvm.loop !75

14:                                               ; preds = %7
  call void @ck_pr_fence_lock(), !dbg !78
  ret void, !dbg !79
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_ticket_unlock(ptr noundef %0) #0 !dbg !80 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !81, !DIExpression(), !82)
    #dbg_declare(ptr %3, !83, !DIExpression(), !84)
  call void @ck_pr_fence_unlock(), !dbg !85
  %4 = load ptr, ptr %2, align 4, !dbg !86
  %5 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %4, i32 0, i32 1, !dbg !86
  %6 = call i32 @ck_pr_md_load_uint(ptr noundef %5), !dbg !86
  store i32 %6, ptr %3, align 4, !dbg !87
  %7 = load ptr, ptr %2, align 4, !dbg !88
  %8 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %7, i32 0, i32 1, !dbg !88
  %9 = load i32, ptr %3, align 4, !dbg !88
  %10 = add i32 %9, 1, !dbg !88
  call void @ck_pr_md_store_uint(ptr noundef %8, i32 noundef %10), !dbg !88
  ret void, !dbg !89
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !90 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !93, !DIExpression(), !100)
    #dbg_declare(ptr %3, !101, !DIExpression(), !102)
  %4 = call noalias ptr @malloc(i32 noundef 8) #6, !dbg !103
  store ptr %4, ptr @ticket_lock, align 4, !dbg !104
  %5 = load ptr, ptr @ticket_lock, align 4, !dbg !105
  call void @ck_spinlock_ticket_init(ptr noundef %5), !dbg !106
  store i32 0, ptr %3, align 4, !dbg !107
  br label %6, !dbg !109

6:                                                ; preds = %16, %0
  %7 = load i32, ptr %3, align 4, !dbg !110
  %8 = icmp slt i32 %7, 3, !dbg !112
  br i1 %8, label %9, label %19, !dbg !113

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !114
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !117
  %12 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @run, ptr noundef null) #7, !dbg !118
  %13 = icmp ne i32 %12, 0, !dbg !119
  br i1 %13, label %14, label %15, !dbg !120

14:                                               ; preds = %9
  call void @exit(i32 noundef 1) #8, !dbg !121
  unreachable, !dbg !121

15:                                               ; preds = %9
  br label %16, !dbg !123

16:                                               ; preds = %15
  %17 = load i32, ptr %3, align 4, !dbg !124
  %18 = add nsw i32 %17, 1, !dbg !124
  store i32 %18, ptr %3, align 4, !dbg !124
  br label %6, !dbg !125, !llvm.loop !126

19:                                               ; preds = %6
  store i32 0, ptr %3, align 4, !dbg !128
  br label %20, !dbg !130

20:                                               ; preds = %31, %19
  %21 = load i32, ptr %3, align 4, !dbg !131
  %22 = icmp slt i32 %21, 3, !dbg !133
  br i1 %22, label %23, label %34, !dbg !134

23:                                               ; preds = %20
  %24 = load i32, ptr %3, align 4, !dbg !135
  %25 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %24, !dbg !138
  %26 = load i32, ptr %25, align 4, !dbg !138
  %27 = call i32 @pthread_join(i32 noundef %26, ptr noundef null), !dbg !139
  %28 = icmp ne i32 %27, 0, !dbg !140
  br i1 %28, label %29, label %30, !dbg !141

29:                                               ; preds = %23
  call void @exit(i32 noundef 1) #8, !dbg !142
  unreachable, !dbg !142

30:                                               ; preds = %23
  br label %31, !dbg !144

31:                                               ; preds = %30
  %32 = load i32, ptr %3, align 4, !dbg !145
  %33 = add nsw i32 %32, 1, !dbg !145
  store i32 %33, ptr %3, align 4, !dbg !145
  br label %20, !dbg !146, !llvm.loop !147

34:                                               ; preds = %20
  %35 = load i32, ptr @x, align 4, !dbg !149
  %36 = icmp eq i32 %35, 3, !dbg !149
  br i1 %36, label %37, label %41, !dbg !149

37:                                               ; preds = %34
  %38 = load i32, ptr @y, align 4, !dbg !149
  %39 = icmp eq i32 %38, 3, !dbg !149
  br i1 %39, label %40, label %41, !dbg !152

40:                                               ; preds = %37
  br label %42, !dbg !152

41:                                               ; preds = %37, %34
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !149
  unreachable, !dbg !149

42:                                               ; preds = %40
  %43 = load ptr, ptr @ticket_lock, align 4, !dbg !153
  call void @free(ptr noundef %43) #7, !dbg !154
  ret i32 0, !dbg !155
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #1

; Function Attrs: noinline nounwind optnone
define internal void @ck_spinlock_ticket_init(ptr noundef %0) #0 !dbg !156 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !157, !DIExpression(), !158)
  %3 = load ptr, ptr %2, align 4, !dbg !159
  %4 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %3, i32 0, i32 0, !dbg !160
  store i32 0, ptr %4, align 4, !dbg !161
  %5 = load ptr, ptr %2, align 4, !dbg !162
  %6 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %5, i32 0, i32 1, !dbg !163
  store i32 0, ptr %6, align 4, !dbg !164
  call void @ck_pr_barrier(), !dbg !165
  ret void, !dbg !166
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #3

declare i32 @pthread_join(i32 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal i32 @ck_pr_faa_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !167 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !172, !DIExpression(), !173)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !174, !DIExpression(), !173)
    #dbg_declare(ptr %5, !175, !DIExpression(), !173)
  store i32 0, ptr %5, align 4, !dbg !173
    #dbg_declare(ptr %6, !176, !DIExpression(), !173)
  store i32 0, ptr %6, align 4, !dbg !173
    #dbg_declare(ptr %7, !177, !DIExpression(), !173)
  store i32 0, ptr %7, align 4, !dbg !173
  %8 = load i32, ptr %5, align 4, !dbg !173
  %9 = load i32, ptr %6, align 4, !dbg !173
  %10 = load i32, ptr %7, align 4, !dbg !173
  %11 = load ptr, ptr %3, align 4, !dbg !173
  %12 = load i32, ptr %4, align 4, !dbg !173
  %13 = call { i32, i32, i32 } asm sideeffect "1:ldrex $0, [$3];add $1, $4, $0;strex $2, $1, [$3];cmp $2, #0;bne  1b;", "=&r,=&r,=&r,r,r,0,1,2,~{memory},~{cc}"(ptr %11, i32 %12, i32 %8, i32 %9, i32 %10) #7, !dbg !173, !srcloc !178
  %14 = extractvalue { i32, i32, i32 } %13, 0, !dbg !173
  %15 = extractvalue { i32, i32, i32 } %13, 1, !dbg !173
  %16 = extractvalue { i32, i32, i32 } %13, 2, !dbg !173
  store i32 %14, ptr %5, align 4, !dbg !173
  store i32 %15, ptr %6, align 4, !dbg !173
  store i32 %16, ptr %7, align 4, !dbg !173
  %17 = load i32, ptr %5, align 4, !dbg !173
  ret i32 %17, !dbg !173
}

; Function Attrs: noinline nounwind optnone
define internal i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !179 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !184, !DIExpression(), !185)
    #dbg_declare(ptr %3, !186, !DIExpression(), !185)
  store i32 0, ptr %3, align 4, !dbg !185
  %4 = load ptr, ptr %2, align 4, !dbg !185
  %5 = call i32 asm sideeffect "ldr $0, [$1];", "=r,r,~{memory}"(ptr %4) #7, !dbg !185, !srcloc !188
  store i32 %5, ptr %3, align 4, !dbg !185
  %6 = load i32, ptr %3, align 4, !dbg !185
  ret i32 %6, !dbg !185
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_stall() #0 !dbg !189 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !192, !srcloc !193
  ret void, !dbg !194
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_lock() #0 !dbg !195 {
  call void @ck_pr_fence_strict_lock(), !dbg !197
  ret void, !dbg !197
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_lock() #0 !dbg !198 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !dbg !199, !srcloc !200
  ret void, !dbg !199
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_unlock() #0 !dbg !201 {
  call void @ck_pr_fence_strict_unlock(), !dbg !202
  ret void, !dbg !202
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef %1) #0 !dbg !203 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !206, !DIExpression(), !207)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !208, !DIExpression(), !207)
  %5 = load ptr, ptr %3, align 4, !dbg !207
  %6 = load i32, ptr %4, align 4, !dbg !207
  call void asm sideeffect "str $1, [$0]", "r,r,~{memory}"(ptr %5, i32 %6) #7, !dbg !207, !srcloc !209
  ret void, !dbg !207
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !210 {
  call void asm sideeffect "dmb", "r,~{memory}"(i32 0) #7, !dbg !211, !srcloc !212
  ret void, !dbg !211
}

; Function Attrs: noinline nounwind optnone
define internal void @ck_pr_barrier() #0 !dbg !213 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !215, !srcloc !216
  ret void, !dbg !217
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }
attributes #8 = { noreturn nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!37, !38, !39, !40, !41, !42, !43}
!llvm.ident = !{!44}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 10, type: !17, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !14, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/ticketlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "2e42b97c575f8696a63db17614240b11")
!4 = !{!5, !6, !12}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_ticket_t", file: !8, line: 195, baseType: !9)
!8 = !DIFile(filename: "ck/include/spinlock/ticket.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c308b76e8f50dc3a0a4f98ae540c37c4")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_ticket", file: !8, line: 191, size: 64, elements: !10)
!10 = !{!11, !13}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !9, file: !8, line: 192, baseType: !12, size: 32)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !9, file: !8, line: 193, baseType: !12, size: 32, offset: 32)
!14 = !{!0, !15, !18, !24, !29, !35}
!15 = !DIGlobalVariableExpression(var: !16, expr: !DIExpression())
!16 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 10, type: !17, isLocal: false, isDefinition: true)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 248, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 31)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 216, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 27)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 88, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 11)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "ticket_lock", scope: !2, file: !3, line: 11, type: !6, isLocal: false, isDefinition: true)
!37 = !{i32 7, !"Dwarf Version", i32 5}
!38 = !{i32 2, !"Debug Info Version", i32 3}
!39 = !{i32 1, !"wchar_size", i32 4}
!40 = !{i32 1, !"min_enum_size", i32 4}
!41 = !{i32 8, !"PIC Level", i32 2}
!42 = !{i32 7, !"PIE Level", i32 2}
!43 = !{i32 7, !"frame-pointer", i32 2}
!44 = !{!"Debian clang version 19.1.7 (3+b1)"}
!45 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 13, type: !46, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !48)
!46 = !DISubroutineType(types: !47)
!47 = !{!5, !5}
!48 = !{}
!49 = !DILocalVariable(name: "arg", arg: 1, scope: !45, file: !3, line: 13, type: !5)
!50 = !DILocation(line: 13, column: 17, scope: !45)
!51 = !DILocation(line: 16, column: 29, scope: !45)
!52 = !DILocation(line: 16, column: 5, scope: !45)
!53 = !DILocation(line: 18, column: 6, scope: !45)
!54 = !DILocation(line: 19, column: 6, scope: !45)
!55 = !DILocation(line: 21, column: 31, scope: !45)
!56 = !DILocation(line: 21, column: 5, scope: !45)
!57 = !DILocation(line: 23, column: 5, scope: !45)
!58 = distinct !DISubprogram(name: "ck_spinlock_ticket_lock", scope: !8, file: !8, line: 222, type: !59, scopeLine: 223, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !48)
!59 = !DISubroutineType(types: !60)
!60 = !{null, !61}
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!62 = !DILocalVariable(name: "ticket", arg: 1, scope: !58, file: !8, line: 222, type: !61)
!63 = !DILocation(line: 222, column: 52, scope: !58)
!64 = !DILocalVariable(name: "request", scope: !58, file: !8, line: 224, type: !12)
!65 = !DILocation(line: 224, column: 15, scope: !58)
!66 = !DILocation(line: 227, column: 28, scope: !58)
!67 = !DILocation(line: 227, column: 36, scope: !58)
!68 = !DILocation(line: 227, column: 12, scope: !58)
!69 = !DILocation(line: 227, column: 10, scope: !58)
!70 = !DILocation(line: 234, column: 2, scope: !58)
!71 = !DILocation(line: 234, column: 9, scope: !58)
!72 = !DILocation(line: 234, column: 47, scope: !58)
!73 = !DILocation(line: 234, column: 44, scope: !58)
!74 = !DILocation(line: 235, column: 3, scope: !58)
!75 = distinct !{!75, !70, !76, !77}
!76 = !DILocation(line: 235, column: 15, scope: !58)
!77 = !{!"llvm.loop.mustprogress"}
!78 = !DILocation(line: 237, column: 2, scope: !58)
!79 = !DILocation(line: 238, column: 2, scope: !58)
!80 = distinct !DISubprogram(name: "ck_spinlock_ticket_unlock", scope: !8, file: !8, line: 271, type: !59, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !48)
!81 = !DILocalVariable(name: "ticket", arg: 1, scope: !80, file: !8, line: 271, type: !61)
!82 = !DILocation(line: 271, column: 54, scope: !80)
!83 = !DILocalVariable(name: "update", scope: !80, file: !8, line: 273, type: !12)
!84 = !DILocation(line: 273, column: 15, scope: !80)
!85 = !DILocation(line: 275, column: 2, scope: !80)
!86 = !DILocation(line: 282, column: 11, scope: !80)
!87 = !DILocation(line: 282, column: 9, scope: !80)
!88 = !DILocation(line: 283, column: 2, scope: !80)
!89 = !DILocation(line: 284, column: 2, scope: !80)
!90 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 26, type: !91, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !48)
!91 = !DISubroutineType(types: !92)
!92 = !{!17}
!93 = !DILocalVariable(name: "threads", scope: !90, file: !3, line: 28, type: !94)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !95, size: 96, elements: !98)
!95 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !96, line: 27, baseType: !97)
!96 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!97 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!98 = !{!99}
!99 = !DISubrange(count: 3)
!100 = !DILocation(line: 28, column: 15, scope: !90)
!101 = !DILocalVariable(name: "i", scope: !90, file: !3, line: 29, type: !17)
!102 = !DILocation(line: 29, column: 9, scope: !90)
!103 = !DILocation(line: 31, column: 43, scope: !90)
!104 = !DILocation(line: 31, column: 17, scope: !90)
!105 = !DILocation(line: 32, column: 29, scope: !90)
!106 = !DILocation(line: 32, column: 5, scope: !90)
!107 = !DILocation(line: 34, column: 12, scope: !108)
!108 = distinct !DILexicalBlock(scope: !90, file: !3, line: 34, column: 5)
!109 = !DILocation(line: 34, column: 10, scope: !108)
!110 = !DILocation(line: 34, column: 17, scope: !111)
!111 = distinct !DILexicalBlock(scope: !108, file: !3, line: 34, column: 5)
!112 = !DILocation(line: 34, column: 19, scope: !111)
!113 = !DILocation(line: 34, column: 5, scope: !108)
!114 = !DILocation(line: 36, column: 37, scope: !115)
!115 = distinct !DILexicalBlock(scope: !116, file: !3, line: 36, column: 13)
!116 = distinct !DILexicalBlock(scope: !111, file: !3, line: 35, column: 5)
!117 = !DILocation(line: 36, column: 29, scope: !115)
!118 = !DILocation(line: 36, column: 13, scope: !115)
!119 = !DILocation(line: 36, column: 58, scope: !115)
!120 = !DILocation(line: 36, column: 13, scope: !116)
!121 = !DILocation(line: 38, column: 13, scope: !122)
!122 = distinct !DILexicalBlock(scope: !115, file: !3, line: 37, column: 9)
!123 = !DILocation(line: 40, column: 5, scope: !116)
!124 = !DILocation(line: 34, column: 32, scope: !111)
!125 = !DILocation(line: 34, column: 5, scope: !111)
!126 = distinct !{!126, !113, !127, !77}
!127 = !DILocation(line: 40, column: 5, scope: !108)
!128 = !DILocation(line: 42, column: 12, scope: !129)
!129 = distinct !DILexicalBlock(scope: !90, file: !3, line: 42, column: 5)
!130 = !DILocation(line: 42, column: 10, scope: !129)
!131 = !DILocation(line: 42, column: 17, scope: !132)
!132 = distinct !DILexicalBlock(scope: !129, file: !3, line: 42, column: 5)
!133 = !DILocation(line: 42, column: 19, scope: !132)
!134 = !DILocation(line: 42, column: 5, scope: !129)
!135 = !DILocation(line: 44, column: 34, scope: !136)
!136 = distinct !DILexicalBlock(scope: !137, file: !3, line: 44, column: 13)
!137 = distinct !DILexicalBlock(scope: !132, file: !3, line: 43, column: 5)
!138 = !DILocation(line: 44, column: 26, scope: !136)
!139 = !DILocation(line: 44, column: 13, scope: !136)
!140 = !DILocation(line: 44, column: 44, scope: !136)
!141 = !DILocation(line: 44, column: 13, scope: !137)
!142 = !DILocation(line: 46, column: 13, scope: !143)
!143 = distinct !DILexicalBlock(scope: !136, file: !3, line: 45, column: 9)
!144 = !DILocation(line: 48, column: 5, scope: !137)
!145 = !DILocation(line: 42, column: 32, scope: !132)
!146 = !DILocation(line: 42, column: 5, scope: !132)
!147 = distinct !{!147, !134, !148, !77}
!148 = !DILocation(line: 48, column: 5, scope: !129)
!149 = !DILocation(line: 50, column: 5, scope: !150)
!150 = distinct !DILexicalBlock(scope: !151, file: !3, line: 50, column: 5)
!151 = distinct !DILexicalBlock(scope: !90, file: !3, line: 50, column: 5)
!152 = !DILocation(line: 50, column: 5, scope: !151)
!153 = !DILocation(line: 52, column: 10, scope: !90)
!154 = !DILocation(line: 52, column: 5, scope: !90)
!155 = !DILocation(line: 54, column: 5, scope: !90)
!156 = distinct !DISubprogram(name: "ck_spinlock_ticket_init", scope: !8, file: !8, line: 200, type: !59, scopeLine: 201, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !48)
!157 = !DILocalVariable(name: "ticket", arg: 1, scope: !156, file: !8, line: 200, type: !61)
!158 = !DILocation(line: 200, column: 52, scope: !156)
!159 = !DILocation(line: 203, column: 2, scope: !156)
!160 = !DILocation(line: 203, column: 10, scope: !156)
!161 = !DILocation(line: 203, column: 15, scope: !156)
!162 = !DILocation(line: 204, column: 2, scope: !156)
!163 = !DILocation(line: 204, column: 10, scope: !156)
!164 = !DILocation(line: 204, column: 19, scope: !156)
!165 = !DILocation(line: 205, column: 2, scope: !156)
!166 = !DILocation(line: 207, column: 2, scope: !156)
!167 = distinct !DISubprogram(name: "ck_pr_faa_uint", scope: !168, file: !168, line: 553, type: !169, scopeLine: 553, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !48)
!168 = !DIFile(filename: "ck/include/gcc/arm/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "f3f9fb174933d4f9d5af6678feea8d14")
!169 = !DISubroutineType(types: !170)
!170 = !{!12, !171, !12}
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!172 = !DILocalVariable(name: "target", arg: 1, scope: !167, file: !168, line: 553, type: !171)
!173 = !DILocation(line: 553, column: 1, scope: !167)
!174 = !DILocalVariable(name: "delta", arg: 2, scope: !167, file: !168, line: 553, type: !12)
!175 = !DILocalVariable(name: "previous", scope: !167, file: !168, line: 553, type: !12)
!176 = !DILocalVariable(name: "r", scope: !167, file: !168, line: 553, type: !12)
!177 = !DILocalVariable(name: "tmp", scope: !167, file: !168, line: 553, type: !12)
!178 = !{i64 2147800866}
!179 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !168, file: !168, line: 127, type: !180, scopeLine: 127, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !48)
!180 = !DISubroutineType(types: !181)
!181 = !{!12, !182}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 32)
!183 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!184 = !DILocalVariable(name: "target", arg: 1, scope: !179, file: !168, line: 127, type: !182)
!185 = !DILocation(line: 127, column: 1, scope: !179)
!186 = !DILocalVariable(name: "r", scope: !179, file: !168, line: 127, type: !187)
!187 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!188 = !{i64 2147729675}
!189 = distinct !DISubprogram(name: "ck_pr_stall", scope: !168, file: !168, line: 50, type: !190, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!190 = !DISubroutineType(types: !191)
!191 = !{null}
!192 = !DILocation(line: 53, column: 2, scope: !189)
!193 = !{i64 222579}
!194 = !DILocation(line: 54, column: 2, scope: !189)
!195 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !196, file: !196, line: 122, type: !190, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!196 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!197 = !DILocation(line: 122, column: 1, scope: !195)
!198 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !168, file: !168, line: 98, type: !190, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!199 = !DILocation(line: 98, column: 1, scope: !198)
!200 = !{i64 2147727541}
!201 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !196, file: !196, line: 123, type: !190, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!202 = !DILocation(line: 123, column: 1, scope: !201)
!203 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !168, file: !168, line: 176, type: !204, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !48)
!204 = !DISubroutineType(types: !205)
!205 = !{null, !171, !12}
!206 = !DILocalVariable(name: "target", arg: 1, scope: !203, file: !168, line: 176, type: !171)
!207 = !DILocation(line: 176, column: 1, scope: !203)
!208 = !DILocalVariable(name: "v", arg: 2, scope: !203, file: !168, line: 176, type: !12)
!209 = !{i64 2147733198}
!210 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !168, file: !168, line: 99, type: !190, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!211 = !DILocation(line: 99, column: 1, scope: !210)
!212 = !{i64 2147727790}
!213 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !214, file: !214, line: 37, type: !190, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!214 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!215 = !DILocation(line: 40, column: 2, scope: !213)
!216 = !{i64 322186}
!217 = !DILocation(line: 41, column: 2, scope: !213)
