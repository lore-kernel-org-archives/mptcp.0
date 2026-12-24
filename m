Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110764;
	b=b9PEedFCY2nhCKKqCfUGBqsUSdySc/wR0n+AwkcpdN1FGtpKVzpnimsCWWisYJGm5tmx
	 fY7GGi6DmAGrRn3q01HRyCQx4Lqd7SWcwqV3PI0hnOqCVL5QxmdLB752+YUVQFmSma8Xr
	 sCaXANC9iXmjUw9C1IbL3uRiXXDkr/pUYrt7Mm9o6hvbeqemjPSTLws6HJHiHJ/Gh64yr
	 AH6S45DQSr06TUphxRNK6sSCMREhen2CAR1jMC3dzySq1l66xNaTsgPXOaYKqz61ryVVB
	 lGovSIK68vfwu3m0tKsWiEGHqtihGx5XY3c0/2QGRj3dj0QL5inM8iCuGF1rNcrC93g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110764;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PXiAxk37JgHHLGQ8c5akCaYc6BeTDwxuFXCn+KIfdVg=;
	b=oAbQMwvWK+ZlVj5Ogyev2HP3oBD/ZRYD3xYVwYjUauHGSWEPNQNkqk5Lwd1QMbsVlMdR
	 YDNoic+0I8RMuC6vBQ6fPokzlIKPI8GiO2nRJ3n+v10Hq6Lx59+u5lo2u4FEVb4AYHAFR
	 3VgX1TK5HWA7BtkuJF5BP4FsbRhdwrQ3cpHw92lH74VC/iupCHmNnPf9OfDUFOjfrFGmX
	 FNJKFn0vaAAH4uY0ZapT2K65phBnEzPOoUtLuRbbvMqaULnHlQKXOfSVWrXREDvTRQHN7
	 YQThoHNEnvcTAKXHWu2gifv5EmAZqWtAo2WgeWSr2nSsKT/SM7x9Lgq7M9rkCg53vDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUrDnEiR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4132606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lUrDnEiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C151B1F000D9;
	Thu, 24 Dec 2026 11:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110764;
	bh=PXiAxk37JgHHLGQ8c5akCaYc6BeTDwxuFXCn+KIfdVg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lUrDnEiRW+FrzfOO5jmbtMnac2KzJJE/aI6fl6RWF9k7yJAGMWIfFuJZtfm6IfdQs
	 hYubQE+kjqIX+EjwXDpeI9RdiciNwIrpYNYi+0yIbTjaI1v9L31p4IUuRVfeBO+WNq
	 55X95tjwHBYtDjLLCSz6A+yNuANEgf0+3A4hHAa5MnU6Pv9roKLBN1hKUW3MDo5CB4
	 Q6A0zi2vc55tZuCVatut1ZZxL5mTOR++C7/1RP6Nv2iw9OKARTaJ1tIXjeR8ba7SPH
	 p6SLUi7kGRb3dYKhSRELsWuWZh/YYIU9c5Ygb/NyK3Me+haA++UQDgaE4+ScFKev0A
	 3dSO68YG1fkvw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:11:58 +0100
Subject: [PATCH mptcp-net v9 05/19] mptcp: pm: userspace: ID0 is not part
 of local_addr_used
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-5-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3754; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=aZkvKiSIdSJ91mLZsW9Gj2bLEbxeSLNB4e9lTmiuDqU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/sloazOvSwsyE5K7fc1mxvWfysqyW7ZcZIy9+27V3
 /l9k047d5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEzksRwjw0JLMR/dhRPCpx/Z
 7JhvZHhcWDTa9M3ke94VVsc2PyuSUGD4K7SNpb0hdb75y/sTuntNbTtijtR/nXydsUVyr1RFYth
 lbgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The PM's local_addr_used counter should not take into account the ID0,
similar to what is done with the in-kernel PM.

The ID0 entry added when the connection is created is not counted, and
it is not removed when a subflow is destroyed. When the same entry, i.e.
without a specific port, is added later on -- e.g. when a new subflow is
created with the ID0, but the initial entry could not be allocated, or
has been removed, as allowed by the next commit -- do not increment the
counter either.

The same helper can then be used to add all the entries, including the
first one. On top of being simpler, the initial address is no longer
added a second time when the userspace daemon did not wait for the
"created" event, and has already added this address with another ID:
with two entries, removing the ID0 would also drop the announcement
linked to the other one, once handled like the other IDs in the next
commit.

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not fixed here: no decrement when an entry is removed with
MPTCP_PM_CMD_REMOVE: pre-existing, fixed by a following patch.
v3:
 - split from patch 1.
 - do the same check when incrementing it to avoid a "leak". (Sashiko)
 - use a new dedicated helper, clearer.
v4: move to one line when declaring is_init_id0. (Geliang)
v5: no deletion part: ID0 entries are no longer deleted there.
    (Clashiko)
v6: clarify that an ID0 entry with a port is counted. (Clashiko)
v9: use the same helper to add the initial ID0 entry, not to add an
    address twice. (Clashiko)
---
 net/mptcp/pm_userspace.c | 29 ++++++++---------------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 786aacecfc82..35bcbd2deef7 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -105,7 +105,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 
 		e->addr.id = id;
 		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
-		msk->pm.local_addr_used++;
+		/* The initial ID0 is not counted, like with the in-kernel PM */
+		if (!is_init_id0(e))
+			msk->pm.local_addr_used++;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;
@@ -728,28 +730,13 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 /* Add the initial local address (ID0) to the local list: easier that way */
 void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
 {
-	struct mptcp_pm_addr_entry *entry;
+	struct mptcp_pm_addr_entry entry = { 0 };
 
-	spin_lock_bh(&msk->pm.lock);
+	mptcp_local_address((struct sock_common *)ssk, &entry.addr);
+	entry.addr.port = 0; /* msk port */
 
-	/* The userspace daemon might have already added an ID0 entry */
-	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
-		goto out;
-
-	/* Fine not to handle the ID0 case in memory pressure */
-	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
-	if (!entry)
-		goto out;
-
-	memset(entry, 0, sizeof(*entry));
-	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
-	entry->addr.port = 0; /* msk port */
-
-	/* The initial address ID doesn't increment local_addr_used */
-	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
-
-out:
-	spin_unlock_bh(&msk->pm.lock);
+	/* Errors are fine: already added by the daemon, or no memory */
+	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
 }
 
 static struct mptcp_pm_ops mptcp_pm_userspace = {

-- 
2.55.0

