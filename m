Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110770;
	b=LvyOOzU39pkofcWc7V9jUR0MXRVdzWqbFOu41xFcdNFzU21S04xhld2fc2N/9lk7Lck/
	 nY5cIjmT8xbwCRNbfhaIDCwTnNGoVWBlZvNzKbyVE04pmZu18xtDHlA8lR5/S+BYey2nU
	 ViOIXX/pk5HTYO3wwHfLJFtVhBIIQ4d6qt4pbBRmuVjQyfTH6KzdduZU8heD6xA6vzyRv
	 OfKa32+6XI13jJcjhctq7gUoRHST9Oo/4qseX208KdBTmNV6ztBI4QTnNKnmssMzQ1AaC
	 60WyhyNHTdtfm4uY88S2t5JoVqKIg61wEoqJt11/viN0RB4M4CMxD/nWge80+GGDc2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110770;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RgcxxVXIK4pPu4PyYW597f1bKBZ6VM93dnmIbQWW+eA=;
	b=PAFpoUFYd1djd1J5v/rFFFBlmWQnYkaYwldGtHI4ENzaXrvx0n4qR9ncSd/tNjYVvupL
	 G3RDUcfgPp4y9+wZiqn0Tfw4iH/w91/+I3AJrMYNbkAoA74kiCKEh4VusZIpo1cr8L+uS
	 e5DocDErrLb9sRE6TiPq7n2BPLHiwyclkGZ2NicLZJOC2cNTS1JVBmtD7J2rKpgHrpqUM
	 fwZhZGCjR5D5V61XDAGMW/nKGrGb1Esb0SSZDmt75vKTNcuUWAVZjY5gFtJzswdayVY9M
	 zAcKQifHYCMNAL0Pqzz7NiHWemmhy5bhALaJ72VXrK/9w9ufV1CH0Tqyu3RSOfig+Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6Ch24oF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DD0606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6Ch24oF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43A31F000D9;
	Thu, 24 Dec 2026 11:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110770;
	bh=RgcxxVXIK4pPu4PyYW597f1bKBZ6VM93dnmIbQWW+eA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=H6Ch24oFOhO+6f++w5W0nultfy1UaW5hZUlIx1qJojuAbT/vR2N8J4tOHQouHO9RJ
	 nUhWfDWWSK/LDso3gtNldj1+qvwNmiPG8MMoV8+9kFtixjShHPQVoJCqLCPjvXCZYw
	 6krUs154/zK4gz4gQwuVYyDgKPzRigTxGO2OcL2qhQ9hva2Y53yG/ja36TfhBtRbYv
	 HJg4gFolgDccgrhzRpkKYCjCHazSrdH6bt9JCGfv+uDM/Tzwm3IN96M9y1kd/8HFRw
	 R/+Xl3ADu/bum9mFv+P13rdbq46fjgTRpkSLCT3L7lVr2FePy/DPPFB12U5jvrbO9a
	 9hne5yu9OCjYw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:05 +0100
Subject: [PATCH mptcp-next mptcp-net v9 12/19] mptcp: pm: count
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-12-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2636; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=E1eURZG7TNrnjuhsIQO1O9POeGIbcU9tXMZwQ8ivFao=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/inkTzixWd7uQuAh4VCZw7LHV1jann7xvbphJWfKl
 zie/UcWdZSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzEj4mR4ftV66ffn1x1FZnO
 nZ2u4XTZ7oQa0x7vHc9//05yNHytXsTI8NxcI22ii/yKYyqSrtfcfVtsJ7D3tZidXLddp5SF6R0
 PHwA=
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
Not handled, and not new: the counter wraps with 256 addresses, and no
error if the ADD_ADDR cannot be queued. The possible race with the timer
is fixed by "mptcp: pm: ADD_ADDR rtx: always stop the timer before
freeing".
v8: new. For mptcp-next: not urgent, only the exposed info is wrong.
---
 net/mptcp/pm.c           | 1 +
 net/mptcp/pm_kernel.c    | 1 -
 net/mptcp/pm_userspace.c | 1 -
 3 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 17b0c8a7efa2..5381bb6d9209 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -470,6 +470,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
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
index 0073ab3fa3ea..93a3b017e762 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -293,7 +293,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	spin_lock_bh(&msk->pm.lock);
 
 	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
-		msk->pm.add_addr_signaled++;
 		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
 		mptcp_pm_addr_send_ack(msk);
 	}

-- 
2.55.0

