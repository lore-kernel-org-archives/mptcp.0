Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546076;
	b=q9GyB2N+EHZYgwQkJE8f3yo8RnaDprNZXi6Vgr+OwyGGGQt49JIu/e0FN/pdOBi59wOd
	 LI2Y6jykU0xxYRugARe6471ftnXSlkcDE1tWKnLM3tL8s2FwA+2oMu/IdsyQTwRWR0Wqa
	 WTuZ4ks5Lg0dydPTlBd+an52s3t3x7X5kboq4PCntWQUrxoga6F29oRhdcNzQzhwKjQ19
	 oaKpnd4AHtpAhxAyKBt+HX5ktplWQR8OLm2IdIVq1AGtyu2QA7iJssEeMSt8ZvXfSW0Ul
	 mAzUo3iaO7wIEBHNA6/H4ncQrbngf5TmqwDZff1RDsFc8KiVMtF9Lgg5EKrmIk4zjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546076;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9rZbQSomu3b1vDF3VE+dUyQZDO2SBOWDuvqIQXH2vx4=;
	b=LgIKR4pXKSxNJwXanGj00qDik2MIwo9hhf4C7u7a0GcHmBvxsHdfoQ+Lit4pEOWsB/bx
	 SshB6xPjlCHmVAs89x8gIEmr483pySMGByDj+d92gLcdBdyPxWziBMMqqWeIUVBzFWuq7
	 koAIysdsFMi/tCj889tOK5VH/YX96oq6yTodUDVNCa+JlASWSlVCZGu3/jHwE9cQnBqJP
	 tNDXXgRq41LctDdq34C+TyTmLG9UpVBIeCZwGuRzb8IanZ+niyrCoOn5Drh4N7Eg4CDrz
	 hvtmH1hvER9fyzh6r9MxtcBThJEJil5AsDCh51STm40h1jRZxCku3BlqXUTlKqWihug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXRdc19h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20FE606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXRdc19h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586801F000E8;
	Tue, 29 Dec 2026 12:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546075;
	bh=9rZbQSomu3b1vDF3VE+dUyQZDO2SBOWDuvqIQXH2vx4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PXRdc19hIABPyYrPlUXztuxRU1aLTALNXvIVNzco6NQZDlKT6SiTB+7XNMO3iQuvR
	 4rNDaiHMoB/1N/9aE1VzN13f245uHlE64OB/AiAfsTniOvNaLUgCLPjVtdqhgXwXTJ
	 LsAdtQIsx+IVTQpDYAABNuLL1Zs/ev4PQI7YM76qrc820meU12UIbesC9FPMFAFDh3
	 DRyh+CTWdNO5tYCTGfNpxzXRNIJIRjNPyxNfZfHScJOCo9P+KuF0mdIhHmxW73xwYD
	 Z2vZdppM1V2yOp0pQZrgj+4Ar6B++m29CpOUaOqlveJ32Ao5jgISZ1crdyWc2+UNoj
	 Qlx/uGcaAEo9A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:17 +0100
Subject: [PATCH mptcp-next mptcp-net v10 12/19] mptcp: pm: count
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-12-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2723; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=aPAWwNBLTGs+7SM4nJAPs8zhBWPUT77GWqLl+/fmiTA=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGszoouh+QlfYNJi1TZoY1juT/yz70itMjpU6OTgZR+1y6Plv
 oh1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmszoosACgkQfCLwwvNHCpf5qgD9Euko
 p5nbXUhQaQwiKAPF87OA0sh/5hG3umKNG9quSbEA/2CIEpRTfEEclb4abcm+7xyhkMpmZ7mxXhO
 dC3nT5doD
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
index b5ed5b21f2e2..813bf9ffd349 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -451,6 +451,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
 		return false;
 
 	list_add(&add_entry->list, &msk->pm.anno_list);
+	msk->pm.add_addr_signaled++;
 
 	add_entry->addr = *addr;
 	add_entry->sock = msk;
diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 5aa085009ecd..8e1f4599f36a 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -398,7 +398,6 @@ static void mptcp_pm_create_subflow_or_signal_addr(struct mptcp_sock *msk)
 			return;
 
 		__clear_bit(endp_id, msk->pm.id_avail_bitmap);
-		msk->pm.add_addr_signaled++;
 
 		mptcp_pm_announce_addr(msk, &local.addr, false);
 		mptcp_pm_addr_send_ack(msk);
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 759a054ef519..ae7227a254d4 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -292,7 +292,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	spin_lock_bh(&msk->pm.lock);
 
 	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
-		msk->pm.add_addr_signaled++;
 		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
 		mptcp_pm_addr_send_ack(msk);
 	}

-- 
2.55.0

