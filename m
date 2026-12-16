Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421200;
	b=McCFOWtHYY8cGTrLES0dJZWIzmOppSGx73QiVX8S/eKOKl9TAfnFMKQ97OE/MYlideYr
	 HWDZf1mXDRoolC2DFRgpatl5FVsbpGzf6XdKOVYMVtoBD4OEqOJXKXozBKOv7yX+gxNAt
	 ByTWrR7y5idh6D4/woK9WgwuRoQTNZQB6m3pomhNFdduoCMl8NSyzprSTYyHaeG05ehtI
	 U9MxoudIsM+gXiqMGZs5EJQ1hRHCmoQRCnbHKsnoMA4NIzUZax5uF0O0v/DvhdxGYG7QX
	 CR61xjypJ5SS3dgpeH71AWWQcZ7c38uwwmkX91vqvWNMRIjlKHTHdyzxNpwNb/qmu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421200;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8nP4DGXopcio9luJWeffJYri/d+I563p7/9uJfbGqKM=;
	b=QxD0sdAzqp97Ii1Xhu49gsvNOARp3xVNwtv2chR5RVY2Hp5+z6uYofvqZUASGGjjEpMD
	 V2tvH+UQqZTSykoloFKednO5kwWGLz80yGbaEQRln8YRHLhF0SxrjPdUdznoH8tvQ2q1L
	 mXMMFyuJvVG6/3JZG12VFEeF2HOM+NooAjzwWjycd29dSGb4sGy8HJXhVGtW5trhmki0B
	 3pAHF7Kwo2wYopgLgLvN/CLDLEA6DpNkOKqP31En38v7z1vPNZUKNaochMf3mURhObnO6
	 RcYwAFIxDDyo3WVpmNgwhKzvZccU8c/FNQ1nOlXhAVWsqhf+wS29bI/bzG0Eeey/hLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5H2492J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF7B606A321
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5H2492J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3993D1F01565;
	Wed, 16 Dec 2026 11:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421199;
	bh=8nP4DGXopcio9luJWeffJYri/d+I563p7/9uJfbGqKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=O5H2492JUNFlf5Cn+DRfF3rQjkjg6m3t4dWV+whwtqn5JTCufOpsCh0zETnJUlIh4
	 9ALOcy3q4LhLy1wKxe7p6Q4VFy3+haDwGAx0ChipLUAkGRXvDKGYLVTni2gOW8/G5Q
	 Pfb3cN12VTA8etHiCSzP5qoinNF07+ALvUsYTQMhp/NfTHtaCF3HVbIvWibuO9iyi0
	 sqvlbjEooPftabE+mCQM6YuzAQQH2cpqsSI0A4QPgDJMtsfiva03HfFe+fEpYGmAYb
	 iMhQLPxcHz4RitT4sDw4sLJ+6gCETm69Xztsysf+9MSunBJr42nojd+kI/4Re87yO/
	 EbsuqeBbY2bYA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:40 +0100
Subject: [PATCH mptcp-net v5 02/12] mptcp: pm: userspace: properly handle
 the ID0 case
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-2-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6408; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Af9zbacy6Fe1JpZzSrZ5gCgyIMRcTqykSMk8RR5Bzg8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKtoOFc0rv5yse64xyIW731u7ZsmV4Ns/P809UulXG
 P1RYv/VjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIls7mT4Z9coGbDlegp3+PoE
 NZEfUms81feaR+qsOB3L2JF/6fv/Yoa/8ktzvrpxFLJwCAcqmbh0bZrcwHx87yK7e6cX5FsuND7
 ADQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow has the
ID "0". It means that when this address and port are used for some
operations -- e.g. creating a new subflow -- they should be linked to
the ID0, and no other addresses and ports can get this special ID while
the initial IP address and port is used.

So far, the ID0 case was handled as an exception: each operation dealing
with the ID0 had to be handled differently. Except that this was done in
some places like removing the ID0, but not everywhere the list of local
addresses was iterated. This way of handling the ID0 is prone to bugs
and harder to maintain. Instead, the initial local address corresponding
to ID0 can be added to the list when a connection is created, and the
number of exceptions can be dramatically reduced, handling this case
like any others with existing local address. The existing exceptions are
going to be removed in the following patches.

Two new small ones are required:

- Not to match the ID0 entry when a new ID is required, and the address
  doesn't match, e.g. when an MP_JOIN is received for a local address
  that has not been announced.

- Not to remove the ID0 entry when destroying a subflow, or after having
  failed to create one: it is linked to the initial subflow, and only a
  RM_ADDR should remove it.

The main downside of this is that each connection will now have one
allocated entry added the list, possibly one more than before. But that
seems OK to do that with the userspace PM where the path management is
done per connection, with many Netlink messages sent back and forth.
Adding a few more bytes per connections on such setup seems acceptable.

Fixes: 4638de5aefe5 ("mptcp: handle local addrs announced by userspace PMs")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not handled: Netlink commands sent before the "created" event, and a
failed allocation of the ID0 entry: only with a misbehaving daemon or in
memory pressure, and only for this connection.
v2:
 - List new exceptions in the commit message.
 - Handle local_addr_used with the ID0 case properly. (Sashiko)
 - Handle needs_id where the addrs don't match, but the IDs (0) does. (S)
v3:
 - Split local_addr_used case: that's fixing another commit.
 - Set port to 0 (msk) instead of adding exceptions in lookups.
v5:
 - Restore the needs_id exception, lost in v3. (Clashiko)
 - Don't remove the ID0 entry when destroying a subflow, or after having
   failed to create one. (Clashiko)
---
 net/mptcp/pm.c           |  4 ++++
 net/mptcp/pm_userspace.c | 32 +++++++++++++++++++++++++++++++-
 net/mptcp/protocol.h     |  1 +
 3 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index ba4de4a7fd2b..da92e8add689 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -551,6 +551,10 @@ void mptcp_pm_new_connection(struct mptcp_sock *msk, const struct sock *ssk, int
 	pr_debug("msk=%p, token=%u side=%d\n", msk, READ_ONCE(msk->token), server_side);
 
 	WRITE_ONCE(pm->server_side, server_side);
+
+	if (mptcp_pm_is_userspace(msk))
+		mptcp_pm_userspace_created(msk, ssk);
+
 	mptcp_event(MPTCP_EVENT_CREATED, msk, ssk, GFP_ATOMIC);
 }
 
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f335eef1d2c9..0a61b18507eb 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -27,6 +27,11 @@ void mptcp_userspace_pm_free_local_addr_list(struct mptcp_sock *msk)
 	}
 }
 
+static bool is_init_id0(struct mptcp_pm_addr_entry *entry)
+{
+	return entry->addr.id == 0 && entry->addr.port == 0;
+}
+
 static struct mptcp_pm_addr_entry *
 mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
 			       const struct mptcp_addr_info *addr)
@@ -68,7 +73,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 		addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);
 		if (addr_match && entry->addr.id == 0 && needs_id)
 			entry->addr.id = e->addr.id;
-		id_match = (e->addr.id == entry->addr.id);
+		/* With needs_id, the ID is not known: only match the address */
+		id_match = needs_id ? addr_match : e->addr.id == entry->addr.id;
 		if (addr_match || id_match)
 			break;
 		__set_bit(e->addr.id, id_bitmap);
@@ -125,6 +131,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
 	if (!entry)
 		return -EINVAL;
 
+	/* Linked to the initial subflow: only removed with RM_ADDR */
+	if (is_init_id0(entry))
+		return 0;
+
 	/* TODO: a refcount is needed because the entry can
 	 * be used multiple times (e.g. fullmesh mode).
 	 */
@@ -713,6 +723,26 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 	return ret;
 }
 
+/* Add the initial local address (ID0) to the local list: easier that way */
+void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct sock *ssk)
+{
+	struct mptcp_pm_addr_entry *entry;
+
+	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
+	/* Fine not to handle the ID0 case in memory pressure */
+	if (!entry)
+		return;
+
+	memset(entry, 0, sizeof(*entry));
+	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
+	entry->addr.port = 0; /* msk port */
+
+	spin_lock_bh(&msk->pm.lock);
+	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
+	/* The initial address ID doesn't increment local_addr_used */
+	spin_unlock_bh(&msk->pm.lock);
+}
+
 static struct mptcp_pm_ops mptcp_pm_userspace = {
 	.get_local_id		= mptcp_pm_userspace_get_local_id,
 	.get_priority		= mptcp_pm_userspace_get_priority,
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..c66f21662128 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1282,6 +1282,7 @@ void __init mptcp_pm_userspace_register(void);
 void __init mptcp_pm_nl_init(void);
 void mptcp_pm_worker(struct mptcp_sock *msk);
 void __mptcp_pm_kernel_worker(struct mptcp_sock *msk);
+void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct sock *ssk);
 u8 mptcp_pm_get_endp_signal_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_subflow_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_laminar_max(const struct mptcp_sock *msk);

-- 
2.55.0

