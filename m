Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656600;
	b=IcIF82IJHv5IG2NQKVOvswulIl1yuCE/AVfn0QDtpo2U+F/leCzgXq2sadCOwVUtiGCh
	 LjrF5cJj4PTpuFIA7dUaaSlBzMMsXvd4FDDLs76SxC324s6L75rAR6qEkGpAUlr2BYka8
	 pMHDBa7GG9ECH+tP/oDOzrjN/PVB7YxXXIAfRhKbCBdR00zHm4O4b0FD/fRpzXjx8TbX8
	 W7cPg4KUI20fQl5rN8HqifmjNF8gqi5Z97XocsAxj1N+FZoZtq7C7Vl5DP7Yj4ZXQHE+/
	 oheKfyeGrzJvJnc7s6wJ75YkRrgfpwFX7+8d8sKydeg7OQAEgtqjXla6gx284Rlxgmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656600;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jYG4hhaq5cMWXkmyKRQn7pTY0GRTc4RivyhxJ0yM5F4=;
	b=QU39WH+EDErN+yWWptWgU1IAM9/tWpVj7vmpQzzOGuHq8hZPgCDAo6QCoelL8mdLqrZY
	 pWKZyWfCwvOFOlZcwJ10WEa7hXTaBIRLFh0NRleWneC7sPQoKSM0TFesZkEh6C2jxVyuN
	 HCBKoj+QBnv0NOYXuyQA3vA3jGltwZY/DocNoSvreXWRuM2GFk8J3cMXuQqwZytIIuEa7
	 S53p6NCDMo2OXtrXojh9nsdwx8Lp58ZzjuU1IuXIJD51gRjYFAYVeXj9A/3iRky2LwhOl
	 I69meAQ+k/MbU6KztS2aIUJxAIJ35rU/z++8ghphq7acpP34SPlKZXr52TUSeYVDOqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTZ+FR8I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06AD606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTZ+FR8I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157D81F000E8;
	Wed, 30 Dec 2026 18:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656600;
	bh=jYG4hhaq5cMWXkmyKRQn7pTY0GRTc4RivyhxJ0yM5F4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HTZ+FR8I9ME6O71DUHpcxG/a11BSCnrammhjbrvafdKb27/SeosdzRfV3zJoZuilD
	 er5rvzwNArbJrbzqJHK+simAb5xvMJCNYn2HEz/S4ZFFm9VX6TlleCdw5G9ZYoeucO
	 xpcPRgCWu6/POeGNlcqnljWMp/aqwCtJyQk7YYr/YE7tpGp4MRt3a5xZuD9g/uXaI3
	 X9Y2zaB14StcQHQNmFd5JaKkcO+ZJ6+TIu8akyhWfpuvgDA/jootWkcGgRc267Auil
	 a06nJ3ijjDQMqNjhMtSFFjoJ2JarIE5yy7aQArWUYpvm6i6F8LT3i+UPFNU//ZSP+n
	 rRHvialypVzHg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:38 +0100
Subject: [PATCH mptcp-net v11 05/21] mptcp: pm: userspace: ID0 is not part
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-5-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3925; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=wsOkOlXOxiP0onGBjUVsX19xk7OaSVOIaQuJKWjK/4s=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNgzyy0zaIz7JTSE64sfkL69VL3/eyxmzYWPnXtzrz3
 I033be7O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZydi4jw/V57xbKfve/L/wu
 oqzjUYGHunLsQ4VdewrX+Hwwtt5TfJLhv5v4ezuHRdXXd635FRa6K5GVMelVlNX5GffZQq8+OBb
 ayw8A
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
Not handled: contradictory requests from the daemon, e.g. the initial
address added with another ID before the "created" event, then the ID0
used with another address.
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
index 4f6471e06133..959b53a90b5a 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -114,7 +114,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 
 		e->addr.id = id;
 		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
-		msk->pm.local_addr_used++;
+		/* The initial ID0 is not counted, like with the in-kernel PM */
+		if (!is_init_id0(e))
+			msk->pm.local_addr_used++;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;
@@ -732,28 +734,13 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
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

