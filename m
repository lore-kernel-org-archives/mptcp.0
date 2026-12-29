Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546072;
	b=dbi2qa3dSHkJoZQAKwSF7bHIxxbXMN71hjKdVk7gUe+tORJcVqp/wDIqdD7qgyjLe3hM
	 qcfvub5v/U4cN7ts3FWrbK/8LUa66aE8Hn+cJ6CvnX6L9PG/SeuGTk0z3+EOGmVzNeNtf
	 q1GhzovKPf6BXEJO/+W0R2Gn6+diGJyAYuoNaHOkwciEETxk5FW4aJ5Ov6hiLBnddwl9i
	 uySJMzTrk9hIax9hGMvSWH+8+DFvmXemkPHlRdsAaxD5zWFZdNJ5I9lHwZqBT9AB0XvDY
	 XpP1aDXNhXEO5zXyXm7nY4MmDHeV9dsd0SnAriEGAqYp9Itib4HTHWh/4W5R7i0d0+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546072;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1iNlsnGCE+dXTGdIDugJBPLOYwVC4OC1sdhTdZriHBc=;
	b=YEA14SQWZltK4TQ2jvHkkKZA1IADevzUelgG94hFdB65lkj3lyssxTEupvBOy/R6hmIl
	 K2wIWcgW51qmJ7UF3JUXhpGAw0B892MCB0TIf9rO68ezvyorBEl31A+1MopI/M2T/8znL
	 4ug2hNA5nNO9rd8MHTGRWePfziohEVjS5B/bXHA7ZcAEKY+k6K7WF80WWFAFmgshK0SEN
	 0qMONKWqAfatztXzLwFPvKt8PG3E+70C6//6L74ACRwLTgq6kf08xOlWgVcsKFcew6YWQ
	 7Pp1yogkBSkO5QHDcBlQ+A9dhzvzQgRBqUNaUoqSWdU75EClnVpaUdhGBUuZ3ODde9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJo3VQYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D588606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJo3VQYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84C61F00AEB;
	Tue, 29 Dec 2026 12:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546072;
	bh=1iNlsnGCE+dXTGdIDugJBPLOYwVC4OC1sdhTdZriHBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cJo3VQYRzowXeBAayX97x8XHcprnzV/+iJPJFfFH74qJLrx7x7tgWRsGSfn6vCc1y
	 fLPdGiXNlhup7zePq5nkEvHAjUu5fCaWX2zhO/nWyb4okdZHbrD2ZTvX0g+EzJTnsn
	 YwhlbtVHFhHNXPWlsBd8/xITJV+OGQeNwbcs7nq2gXcIp9OOTei1yC6CAS5yXP1pIA
	 PvNgf+cyzDjjIkUU9fQfXaEv7vGmyr7Tm4/BfdqUeNLoHTetKz3KnHmhVBKGULY12e
	 L4IJ0B/g8mVJgV5adVVoyWXpVSLKO4Q6DXgkriJ2egFt8gZeOOLIlAqPmdi5WWA1pQ
	 vmkkYm+XZsdQw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:13 +0100
Subject: [PATCH mptcp-next mptcp-net v10 08/19] mptcp: pm: kernel: use
 announced ID for initial addr:port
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-8-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5225; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=XuQ8vPSOiDrgidkYW3CZyXmZUq3tI2VioDmx3MTeAXU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF3WI5MY9r07OPC3qcGOT0/q5tz/zeGoc5TrEySfbk
 OUv//h6RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQ4jBj+J/DemPnvUeGDt9bm
 qxvPecZtSBKZn+1/9nHJgb+BEfcm7mdkaPmuEPOQ5ZSyv5vJ8QkCK39IepzTXM6X7LNmz/pExel
 B7AA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The initial address can also be announced with another port, and then
with its own ID. But when an MP_JOIN to this port was received, the ID 0
was used in the reply: the port was ignored when comparing the local
address with the initial one.

The other peer then links this subflow to the ID 0. When this address is
no longer announced, the RM_ADDR contains the ID from the ADD_ADDR,
which is not linked to any subflow: this one was not closed, on both
sides.

Instead, use the ID this address and port have been announced with. An
MP_JOIN to another port is only accepted if this port has been
announced: this check now also gives the right ID. This is not needed
with the userspace PM: its ID is already taken from the list of local
addresses, where the announced one might no longer be.

This issue has been found by an AI code review agent (Clashiko). It can
be reproduced by adding a signal endpoint with the initial address and
another port, then removing it once the subflow to this port has been
created.

Note for the backports: this patch depends on "mptcp: pm: userspace: no
ID0 exception for RM_ADDR", for the userspace PM. In v6.12 and older,
the modified helper is named mptcp_pm_sport_in_anno_list(), and it is in
pm_kernel.c in v6.12, and in pm_netlink.c in v6.6 and older. It can use
the lookup helper, named mptcp_lookup_anno_list_by_saddr() there.

Fixes: 5bc56388c74f ("mptcp: add port number check for MP_JOIN")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: new, for a pre-existing issue found by Clashiko. For mptcp-next: not
    urgent.
v10: get the ID when checking that the port has been announced, instead
     of looking at the list twice. (Clashiko, Sashiko)
---
 net/mptcp/pm.c       | 18 +++++++-----------
 net/mptcp/protocol.h |  2 +-
 net/mptcp/subflow.c  | 10 ++++++++--
 3 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index d435e5d66ab4..b5ed5b21f2e2 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -195,25 +195,21 @@ bool mptcp_pm_announced_remove(struct mptcp_sock *msk,
 	return ret;
 }
 
-bool mptcp_pm_announced_has_ssk(struct mptcp_sock *msk, const struct sock *ssk)
+/* Return the ID announced with the address and port used by ssk, or -1 */
+int mptcp_pm_announced_get_id(struct mptcp_sock *msk, const struct sock *ssk)
 {
 	struct mptcp_pm_add_addr *entry;
 	struct mptcp_addr_info saddr;
-	bool ret = false;
+	int id;
 
 	mptcp_local_address((struct sock_common *)ssk, &saddr);
 
 	spin_lock_bh(&msk->pm.lock);
-	list_for_each_entry(entry, &msk->pm.anno_list, list) {
-		if (mptcp_addresses_equal(&entry->addr, &saddr, true)) {
-			ret = true;
-			goto out;
-		}
-	}
-
-out:
+	entry = mptcp_pm_announced_lookup(msk, &saddr);
+	id = entry ? entry->addr.id : -1;
 	spin_unlock_bh(&msk->pm.lock);
-	return ret;
+
+	return id;
 }
 
 static void __mptcp_pm_send_ack(struct mptcp_sock *msk,
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index d76720895684..467f65204907 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1183,7 +1183,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
 			      const struct mptcp_addr_info *addr);
 bool mptcp_pm_announced_remove(struct mptcp_sock *msk,
 			       const struct mptcp_addr_info *addr);
-bool mptcp_pm_announced_has_ssk(struct mptcp_sock *msk, const struct sock *ssk);
+int mptcp_pm_announced_get_id(struct mptcp_sock *msk, const struct sock *ssk);
 bool mptcp_pm_has_subflow_saddr(const struct mptcp_sock *msk,
 				const struct mptcp_addr_info *saddr);
 int mptcp_pm_nl_set_flags(struct mptcp_pm_addr_entry *local,
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..25e185b7de2d 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -270,14 +270,20 @@ static int subflow_check_req(struct request_sock *req,
 		}
 
 		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
+			int local_id;
+
 			pr_debug("syn inet_sport=%d %d\n",
 				 ntohs(inet_sk(sk_listener)->inet_sport),
 				 ntohs(inet_sk((struct sock *)subflow_req->msk)->inet_sport));
-			if (!mptcp_pm_announced_has_ssk(subflow_req->msk, sk_listener)) {
+			local_id = mptcp_pm_announced_get_id(subflow_req->msk, sk_listener);
+			if (local_id < 0) {
 				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
 				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
 				return -EPERM;
 			}
+			/* The userspace PM has already given the right ID */
+			if (!mptcp_pm_is_userspace(subflow_req->msk))
+				subflow_req->local_id = local_id;
 			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
 		}
 
@@ -1014,7 +1020,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 				pr_debug("ack inet_sport=%d %d\n",
 					 ntohs(inet_sk(sk)->inet_sport),
 					 ntohs(inet_sk((struct sock *)owner)->inet_sport));
-				if (!mptcp_pm_announced_has_ssk(owner, sk)) {
+				if (mptcp_pm_announced_get_id(owner, sk) < 0) {
 					SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTACKRX);
 					subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
 					goto dispose_child;

-- 
2.55.0

