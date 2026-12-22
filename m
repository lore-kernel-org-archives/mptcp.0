Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952472;
	b=HI+4eoM+Oj6UVUWmn34tjMe2EXT07ZD2MjuD/6hJWSG94hMtu0gW8c7JfaH98uAZIcJV
	 F6thNpVoVq7fSJXngdDIiCHqdwjsr+keohl8bncAMjF+9tTK0fkLXThXIiqVeC+9al+xr
	 nOgwg7CjXy5zwX7PpcCbix+LDaRduywuvN52X0liO4a8xS8COssuTtFofZWRlTnbbHvkF
	 ceqmgac7TgLGSNj4MwAXV142Pbe0S7XtaSeATXF6/lZgvCDCF3xFoyV1TaYEW0ojX/e3i
	 rdkGzhqzgW5qy2lHWXOdrTcSoqjBXZ6hRQn8C0W01nPnhjVWRZFWCelF8EbN2U0bHMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952472;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TnJD2/uKmNg3AwDWINeyYVJ1OG+sxBl5MkW1UnbbMTA=;
	b=n/ZKZiR2qT2xFKxxAYt3T6ST92OccAW5NHshLWqVA7mqD3BaFUXt9PU/kAqOzADaJ22j
	 uxditoCzzDQ2LJoP5OOm3XuhNWjAs2hT3jQWQPM+MMFTLPCMs9PlpC8+RRLlFAX6hQStf
	 3UofQVxtnrMAsuUZ6L2PJ2Gngx/Yvj0U38muBGlmyBq6PfZF5hKxdXg+5Rb1/KzQuOqH1
	 QXHblk1ILw+N7tVpGtlGXEHhWhFW48+vqfmCVw5kpRiblfnzJ09xJaWzt5oeQ64Rldr+G
	 aAKhiUUhS8OsOAllx4+lsP1Cdf/8gYpyiJEG/W6kn5SA8LNY5eRLNWDQIp271FWuCMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwIEUOfe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6518E606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwIEUOfe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8401F000DA;
	Tue, 22 Dec 2026 15:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952472;
	bh=TnJD2/uKmNg3AwDWINeyYVJ1OG+sxBl5MkW1UnbbMTA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fwIEUOfegiv5T8ydtEkozyx2ZxyijePb1TReg+46O7Z7scK4Kp7G/HeIyc3pg7Lfx
	 U7/Q9gPuvhAwxpCBOCkeqq1U2J1L1EYSZSxD8rAFjucEeukOlBUahYoi/ihxps5Dq2
	 VwU0gHHpZlCRPdMglv+8QTIsEvbsUKXbXPQ1ZVn8qbo/vrHlHh6OamhmaYL6maa5dc
	 tHf59Jkov0XN1qFqVmoEhUzS3BlLLVLxyq6G7YEAZbFZR+Zv1ACOq8CPkK5hBRjIK+
	 dH/0KdYNerrT7EA4RyRmHc4pvxFjjuw0j3PlCmf0rTqiQN4VsjqCq6NhI14RlbaPZt
	 8rde0dyATU5ww==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:11 +0100
Subject: [PATCH mptcp-next mptcp-net v8 10/16] mptcp: pm: count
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-10-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2411; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=+zs7Y8ZlnWo+kUaZsx5p1rmXEZ/uoKMoQYuWmjPrBl4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jp+YYa20W/2Hy3uHfOWLJ3mvuhz+HiO1mKeFxWKWy
 lem3YUiHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABO5pszwmyVr/sWs8LawiAV/
 lh9crTrN6wf7LeGO2qgAAYf5U0sPPmT47z3j6uOp9zTMvL3DZtca+75yY1t1u1pnZtTnq5O/Peu
 bzAwA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the userspace PM, the same address can be announced again, to send
a new ADD_ADDR. Each time, the add_addr_signaled counter was incremented,
but it is only decremented once, when this address is removed. After
that, the counter exposed to the userspace, mptcpi_add_addr_signal, is
wrong until the end of the connection.

Instead, only increment it when a new entry is added to the list of
announced addresses. No changes for the in-kernel PM: an address is never
announced again without having been removed before.

This issue was found by an AI code review agent, and can be reproduced
by announcing the same address twice, then removing it. After that, no
address is announced, but 'ss -iM' still reports:

  add_addr_signal:1

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v8: new. For mptcp-next: not urgent, only the exposed info is wrong.
---
 net/mptcp/pm.c           | 1 +
 net/mptcp/pm_kernel.c    | 1 -
 net/mptcp/pm_userspace.c | 1 -
 3 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index da92e8add689..d94421739f56 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -459,6 +459,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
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
index 8581b4acac7e..220ad199caae 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -267,7 +267,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	spin_lock_bh(&msk->pm.lock);
 
 	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
-		msk->pm.add_addr_signaled++;
 		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
 		mptcp_pm_addr_send_ack(msk);
 	}

-- 
2.55.0

