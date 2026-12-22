Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952470;
	b=CiCjEHYMhfAEjVADUy9AlZNopxHhrGz2v+Qx+67QolZ4udxmsHybVka4M2GjN3neHolf
	 KkUDGTrf8A5KixdY2xan1N4eDLBkBV1KPmR7iU+1thPTYHp/2wel2nFI3yKoNM/Vd530O
	 0daNRm1BrcQQX0xWBvKVVDltjFQs1yiFjfxW5OkvcTQmf/GZEATP4ljNPHbhUk0X1UJh6
	 Jozr9G+xNTjEbmJ+8Lt1sPU+FdYFnyKiCpYTDDdYfxi5yueR9JIRX+tTSrw24qFvFPMq1
	 0ghexTGcaZh7bLFUhcDIn4kkyPwSGycj3Uc/I825ng+RXaNHz6jwtUSp7E+Tp+jHlDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952470;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NVvE4JIoJT1geLndc/Z0qZ0ZUEriJqyP4Pok8FsS9pQ=;
	b=bHIuKUCkR9+MwiLR3+nNP+Lu0Y96w9Ft0zdkHUQ8p3PR8DGhSs9RIluyMta5GKsJpvgx
	 hMJlLy6c0In39dLE3ID5XJTz0iosd7Hd6iOhgdbPnH+24Wajxm2PYzPr1gkevrIRZlvfj
	 CwYTjugsL2dLqYI7hh8PliqFZ60FGy+0CTQqCHsQfvadTS6hLzM3jRSquRJPmjyuEX/TB
	 nnSi1mcK+6cFQXG7S0DJelXSDoKNEBDVGn8XHvSa5Aun/nqVaFsUG0DkMIg1QvLylE6BX
	 Xa87MkYA8VIYgT9SwpP4r6ddmftHRGVvpQOsyTyAq5slA12qtarYCtJMCksFJt4O2fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gezrZ1pW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F2B606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gezrZ1pW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E24511F000E7;
	Tue, 22 Dec 2026 15:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952470;
	bh=NVvE4JIoJT1geLndc/Z0qZ0ZUEriJqyP4Pok8FsS9pQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gezrZ1pW366O05pbxSc/31Z6HmbMzcG6bkNgTjA74alb0ARsTlS1p8sxy5xtlvtsS
	 IbDjP8i7nRAWpjm8Scc4ZMooq0lLAUkUokszMD0MqW5PHJpGSltdH3xisaaijSQ4fX
	 +3e/ya/8OElzPiGBDt4euE1vtoLYomOcTySS8yMpU1quEY6IZUb3LgQhURu3PrKznE
	 uu2HwBZNgp0nhJz+q3UGBZu67lDfZYDQUUswkW3Jvq0hmArUJd9pfbNOxCINmMhC0E
	 oMjed29CjugInOIzXfuJo0i+kjRGZennek6iDWKyZWd101VmV0B44lsM4CVQ9MYg/E
	 6Thel2qYv/bdA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:09 +0100
Subject: [PATCH mptcp-next mptcp-net v8 08/16] selftests: mptcp: join: fix
 userspace_pm_rm_addr helper
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-8-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3131; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=66Fc24j/Jn+FEGdrokfsY3bimIk7EMRkT01duQClBhI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh9/EP29PdBJwzHF9Xn/jg2FN/tCmOXn/VFwrJ1j9
 s47Uiayo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCLzJzIyLFqqx7njAWfCv+YW
 t4tGfTEOYj8+c328VvzfteFFbH66PiPDFcc231s/rOvVuNYlhjm+i7nBOSVo8bGuSOnXZ/X+7K7
 iAwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After having sent the RM_ADDR, this helper waits for the RmAddr counter
to be incremented, but on the sender side, while this counter is only
incremented on the receiver side. Each call then waits for the whole
timeout, more than one second, without checking that the RM_ADDR has
been received.

Instead, check the counter on the other side, as done in
pm_nl_set_endpoint(). The wrong side has been checked since the
introduction of this wait, which was simply skipped before commit
9168ea02b898 ("selftests: mptcp: fix wait_rm_addr/sf parameters").

This timeout was also giving time to the sender to close its subflow,
and to the receiver to close the one destroyed just before, before
checking their counters: now explicitly wait for that.

This issue has been found by an AI code review agent (Sashiko), while
reviewing a patch adding new calls of this helper.

Fixes: 4369c198e599 ("selftests: mptcp: test userspace pm out of transfer")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, for an issue found by Sashiko. For mptcp-next: not urgent.
v7: wait for the sender to close its subflow. (Clashiko, Sashiko)
v8: wait for the receiver to close the destroyed subflow. (Sashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 04011c6ae988..ea1cf45f3682 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -3870,15 +3870,19 @@ userspace_pm_add_addr()
 userspace_pm_rm_addr()
 {
 	local evts=$evts_ns1
+	local peer=$ns2
 	local tk
 	local cnt
 
-	[ "$1" == "$ns2" ] && evts=$evts_ns2
+	if [ "$1" == "$ns2" ]; then
+		evts=$evts_ns2
+		peer=$ns1
+	fi
 	tk=$(mptcp_lib_evts_get_info token "$evts")
 
-	cnt=$(rm_addr_count ${1})
+	cnt=$(rm_addr_count ${peer})
 	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
-	wait_rm_addr $1 "${cnt}"
+	wait_rm_addr ${peer} "${cnt}"
 }
 
 # $1: ns ; $2: addr ; $3: id
@@ -4159,9 +4163,11 @@ userspace_tests()
 		userspace_pm_chk_get_addr "${ns1}" "10" "id 10 flags signal 10.0.2.1"
 		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
 		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
+		wait_event ns2 MPTCP_LIB_EVENT_SUB_CLOSED 1
 		userspace_pm_chk_dump_addr "${ns1}" \
 			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
 		userspace_pm_rm_addr $ns1 20
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
 		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
 		chk_rm_nr 1 1 invert
 		chk_mptcp_info subflows 0 subflows 0
@@ -4273,6 +4279,7 @@ userspace_tests()
 		chk_subflows_total 2 2
 		chk_mptcp_info add_addr_signal 1 add_addr_accepted 1
 		userspace_pm_rm_addr $ns1 0
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
 		# we don't look at the counter linked to the subflows that
 		# have been removed but to the one linked to the RM_ADDR
 		chk_rm_nr 1 0 invert

-- 
2.55.0

