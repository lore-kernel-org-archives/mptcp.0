Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656608;
	b=QoEkSI2qdb0QqOGGIVT2U/+YVUKRfdAop6P6R8xxK5EabR3VusYAP+jGxjCAK/UIy4UL
	 Eyzg5X6koHepIwc6M26wo4I0QNrqre5ZeTgUZJfRG94qmqeu2mPxBaAWEhNr28z3crhr4
	 Ln1SDoK36wewJbXqAlAmhglXnWXkAgxyMkETKx3EssD5FIErPmCEXxT/cMpoN6PUT4AP7
	 I6zJNzcjnJfOlD5LJKarY8SLyGKFSoqjvnxU/vJCgvzjTCKpk7jfHOjPLfYbifATePnHc
	 zxf8BYodMwehpacqkvGotVji9DEIXqAjKCScxDQjKwsvwRA8k/sMo57vzMVl5ErJScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656608;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BDcxJRHNrD+tma9FR9pLnzGrVhTaPpcF/ch+lIl8m+4=;
	b=eDOVtKt9Pun10rr1cyqJtRdZwqAWU+PG1ro21AspmjefxwIz6wspYMXaDXhs4ObrQ3or
	 XwerXCcDWOCqHczXesnAZHBcfZ1rMgsspaVZ01A2aDmBm8YKLOm8FVZ/oLUS27PVCYHWa
	 qhItqrlI4T+kF4tFLzxMGNirSGDAWX6AS2TslC38XJfPzWf8CJ+ECMHYT/2Hzo1uW0fUv
	 23jxxvATFVL8pZLE7SY3V//7I8ks23jRevv/rTTNW2+s74KaAtR3eW7QzreX/OqHwVq6f
	 qgtwTKTfs41fR8znwmj/eBhZKOVn3yyv31hdXxGy31aTgZRRB8QVkhJvm6yD4kb846A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jgb5slG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E35606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jgb5slG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ECF61F000DA;
	Wed, 30 Dec 2026 18:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656608;
	bh=BDcxJRHNrD+tma9FR9pLnzGrVhTaPpcF/ch+lIl8m+4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jgb5slG60T5JaV80GDcdM3ou/SSme1AXWxOrKbmEAQkvD8IJ8iSfkAWqU3SCreKgJ
	 37w7OaEsKCOMDQrMETbLi5pg/CRbpd4MqqYZxeZEvLAGTyWLvuvnoBjcgDFvKD7yGI
	 Fj4oGhsndOnwgYE7b7KF9XO5gQwTxULA+DsslmLONp2RVYSrGOaStpWaNYvwohIh5u
	 gTRN3UwkpfnR1YICw9J+A7xyubTZGKbL38nh7QGzL84kD+55ezJmHwyCl5sZh+GlGg
	 iSGJypyELEGj52Ij8GfYXJXcmO8ItKArbHNW+12aVSpQXBPmgBHOSTgdLmnS9qlySC
	 i163WHuMhrtXw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:47 +0100
Subject: [PATCH mptcp-next mptcp-net v11 14/21] mptcp: pm: count
 re-announced addr only once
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-14-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2723; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=dvkZVJmOErOcndHYZj+HJSNt6diyfMHBnNE1LFIsTXQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg/xsvbcnCvvqzzf+9q3s2/4+yyM5779wMjHu+8plc
 Syk+Qd3RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwERseRn+6f2Vcj/8ap+z2hnT
 iUs0Cms0Lji5Zp47IrHyhOsXLt0juYwMj+cdW/O8escN3v0/Gw+Yf+76xJ8vlDvlxIGgPpUnsrP
 XswIA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the userspace PM, the same address can be announced again, to send
a new ADD_ADDR. Each time, the add_addr_signaled counter was
incremented, but it is only decremented once, when this address is
removed. After that, the counter exposed to the userspace,
mptcpi_add_addr_signal, is wrong until the end of the connection.

Instead, only increment it when a new entry is added to the list of
announced addresses. No changes for the in-kernel PM: an address is
never announced again without having been removed before.

This issue was found by an AI code review agent, and can be reproduced
by announcing the same address twice, then removing it. After that, no
address is announced, but 'ss -iM' still reports:

  add_addr_signal:1

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Not handled, and not new: the counter wraps with 256 addresses, no error
if the ADD_ADDR cannot be queued, and no WRITE_ONCE() for this counter
of 1 byte, only read without the lock for the stats. The possible race
with the timer is fixed by "mptcp: pm: ADD_ADDR rtx: always stop the
timer before freeing".
v8: new. For mptcp-next: not urgent, only the exposed info is wrong.
---
 net/mptcp/pm.c           | 1 +
 net/mptcp/pm_kernel.c    | 1 -
 net/mptcp/pm_userspace.c | 1 -
 3 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index ae1fef681fbc..f146d1887328 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -455,6 +455,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
 		return false;
 
 	list_add(&add_entry->list, &msk->pm.anno_list);
+	msk->pm.add_addr_signaled++;
 
 	add_entry->addr = *addr;
 	add_entry->sock = msk;
diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 15c15718e982..6deae4d109e5 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -398,7 +398,6 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
 			return;
 
 		__clear_bit(endp_id, msk->pm.id_avail_bitmap);
-		msk->pm.add_addr_signaled++;
 
 		mptcp_pm_announce_addr(msk, &local.addr, false);
 		mptcp_pm_addr_send_ack(msk);
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 5a7bc209b342..bdfc75d71430 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -287,7 +287,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	spin_lock_bh(&msk->pm.lock);
 
 	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
-		msk->pm.add_addr_signaled++;
 		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
 		mptcp_pm_addr_send_ack(msk);
 	}

-- 
2.55.0

