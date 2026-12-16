Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421205;
	b=rU9VkEFyenrFP6j6FRMo/oH1epW76kgnl3V7QYU4JvmUFpEyAq30KDLelslzLfgXNwEM
	 50mhEmoWhds2wu2bZU5ywJL8Vakzzg+kMp3uOcfA8xL0+Rv00DsC7GSmwjtwXcbAjSfMW
	 8D/wP8Mi2Ttz+TUtubDiDEt+Zug9MBLPHYgAEGukZoXxRWn2zKpULwr00DNFAsxDSINiK
	 Ef4g4JqI76PPwlY0kXF3EkyP86YaqkLtyaJhQiPpp35RWX2kj+i4DB+cGG8jSViiA6sBs
	 VFyc3wy1kHanunU0aVdtkyQbXBHSiv0W5HGU2CcJeB0bQyVBe//co02AS4aUqPBGVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421205;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B+9mkJaofkcoOa6ha/VsN+a/LApRZ22NPK7TAsphYvU=;
	b=Nr4iKIPGcejKKBX0ViqbPvnHndoPX/nhurQ0Kr6h50bPgePnsO4Wq3EWkYZrNsbu3lWW
	 qxeN4cTdBPnH+HZFS8+/xA5Rh0RUm0OybZiXgAPpxuxz5RVPZoYJlARvaSUnlQsa/X3JE
	 B7z34989ToiRQqLtCyrqbwMZOJhRLT52+utllWhJJonI70VXCI95wSK0QK+uvlj9kuYyX
	 vN5IJF2i+GrEnSIcbgZXjLPyRdUvoq3FkpO2ugxmsqS/YUet9Gstmc4d/iGYiEHTAezWS
	 HdyW4PPyUZIBcV3KTo600rP+igJLqGb87QfZmUr4c0/zpoh6ArzVAV/gtFzObwijGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Di1wXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14979606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Di1wXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBFB1F01562;
	Wed, 16 Dec 2026 11:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421204;
	bh=B+9mkJaofkcoOa6ha/VsN+a/LApRZ22NPK7TAsphYvU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=e0Di1wXYsVv+c5A4spN79c3mCFbK+InZCvm/lR7QtC6uw+ximEkg6Cv7On7xl/53d
	 SyPEkoXgyxYNdDyOIus6O8AIly/my+MYfWuRstdJaVtT0X55loFhgd98L7iISJJZwO
	 AdC9embpQPTL6RC18b0TA8OCAjhO5zQW8Wzvdy+f73q4qxqb3xl9yBXWRwxQpLHjO8
	 dWMOHi0VzypHscVvmmMZ76xlrudg26kVR+PcsonrQMTwR0Lgfgsn0aOMvQgItoCHko
	 X2YV4RqXnbnS5rNB6CGb5+IQR8vEiZenL/6JnIVyQMAfgE41hWNd0d+XGsIlHHZJJX
	 x2KDuEr214Y3A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:46 +0100
Subject: [PATCH mptcp-next mptcp-net v5 08/12] selftests: mptcp: join: fix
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-8-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1813; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=SfKVhuXuXzDaHCBpGd6JN4adiESxO7//gfgdb9TWMzk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKrrmSHUYbr8foOf0QZ9hjrfPjffVc0L9T6sXrMxSO
 ndDJLu2o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKzwhgZNhxSLj3xoWDj2VuO
 /+5d51wxnf+84O214o9XcnyvO/Hjug8jQ2cG36eFm9rlokzkyg0Zv/bP3jvh7cmakj7LwiVXJcU
 f8gAA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After having sent the RM_ADDR, this helper waits for the RmAddr counter
to be incremented, but on the sender side, while this counter is only
incremented on the receiver side. Each call then waits for the whole
timeout, more than one second, without checking that the RM_ADDR has
been received.

Instead, check the counter on the other side, as done in do_transfer().
The wrong side has been checked since the introduction of this wait,
which was simply skipped before commit 9168ea02b898 ("selftests: mptcp:
fix wait_rm_addr/sf parameters").

This issue has been found by an AI code review agent (Sashiko), while
reviewing a patch adding new calls of this helper.

Fixes: 4369c198e599 ("selftests: mptcp: test userspace pm out of transfer")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, for an issue found by Sashiko. For mptcp-next: not urgent.
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 165265b628f7..938a899858f6 100755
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

-- 
2.55.0

