Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656604;
	b=xvCsmziPcHTJbtszlYo6YpXcCrQLp9eU9stUBXfazu9tucTe/MLzfWbyIpUrpZt7B4Dp
	 GzWtAkY+M+rG7R6u896oU2/bg1Hh/46xxLtb+FYUmEGxuyovkAOKwM/dzPuhf9Sz6+eK5
	 Omut4jkdg0Tyf9trB+pyD5ZaiUY2zOEYbHOLiDa91EwGP6044897xutdGgsFcpS05SD4o
	 tcKmmHb6wtPAGthvv0tp5eIs7nT6DN8XkvxpNXNXl5zVsU3X4Ld4bJouucNqAtTFH8AIy
	 Dhh5PSOGs7HTIZ8ggoX7ReqlA9rMB77+5H8RUmRmB4SO5WX1s9ft7Elk2H0QNdCSStg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656604;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0ihfKpxWfqTarBw1AheZRB8cYAOpcD3UBJugdWyA9t4=;
	b=tOTrbZ93me4vRQvQdECCdxjOdR5Zk3ffxxPY66RL8kbf703Klju/dHgJdbVPH4H8eTkh
	 YsXV06HEPfEbkprht1EBEmtXTs03OWZ2sfM023mF33x8ETmIkAQUY7M8kT5DTo/dStYN1
	 q9kGTBIrS4sG93WIUtVSTrHjU7fUyiZCXltzF8sRk9zXxj+2cs50lfKfRU5epzFRbDE0s
	 Ib1eSpOCPfgdv1gTRXek0oXb68uoXGdYoCa8hEaUA3/v8Yvn79aE1ens+gwA/9ATBHxPF
	 TFZb+40yG6yKckrp6kbWZgR6W4/+xsZDIDqu7bLLRxUBoJkI24M3UOUgE3bQ8gPPTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGPqgsHZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24EB606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGPqgsHZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569581F000DA;
	Wed, 30 Dec 2026 18:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656603;
	bh=0ihfKpxWfqTarBw1AheZRB8cYAOpcD3UBJugdWyA9t4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VGPqgsHZSBhkRoiVmsU2+ixLMjjx8zUPgNPvfpr9zLUIu1lZxa+zc2pc24UCxp/UH
	 3Hf0Btb9EBvjMs5wPi3NZ6nIPlH5M7eFjJxoc8WeSBU1UogZNPggIXdxFPGL69z01D
	 tnuAoIvYCdThwctVNOQhgiplVzKZp8fQt0rV7SWmo6e58tj6dKF43vry3qabhFbmsK
	 DHWjj301R9iEhDbklIjCb0HEh+nl7/jxDRqa6fhxQWRSRolKChe7k8qPanFWLl2sxO
	 iQE55NTzZUqPfgc3KZThaiTFgWGeu8W5Y9PH1u5/Wt6GEOr+JZ7iJTP0XfdWkbVQOx
	 avhwRxFc8zjqw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:42 +0100
Subject: [PATCH mptcp-next mptcp-net v11 09/21] mptcp: pm: kernel: use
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-9-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5508; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=MVBY2JVJgrIIvPZ83/roJsirog507uGvWzDcr8llfNo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg7zf7SlO7IkLfiKlpcaazHmR5c88496NP/Xl9FOTL
 jFp+wl1lLIwiHExyIopski3RebPfF7FW+LlZwEzh5UJZAgDF6cATOToNUaGZtfnos/yGHsVp9gs
 ERaZ6O5SX+7x5XnGV7VrMw9u9n8oxvBXqFNlQ9KehV+qt6bwnSrdfOmG/aX2rOXHT94X/D9LVfE
 JCwA=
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
v11: notes (Clashiko): the ID is not compared again when receiving the
     3rd ACK: it can only be different if the endpoint has just been
     replaced, and the peer closes this subflow with the RM_ADDR. This
     is validated by a new Packetdrill test, instead of a selftest.
---
 net/mptcp/pm.c       | 18 +++++++-----------
 net/mptcp/protocol.h |  2 +-
 net/mptcp/subflow.c  | 10 ++++++++--
 3 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 7eddf0c2d744..ae1fef681fbc 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -199,25 +199,21 @@ bool mptcp_pm_announced_remove(struct mptcp_sock *msk,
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
index c13089217cdd..0cd3c85dbeb4 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1186,7 +1186,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
 			      const struct mptcp_addr_info *addr);
 bool mptcp_pm_announced_remove(struct mptcp_sock *msk,
 			       const struct mptcp_addr_info *addr);
-bool mptcp_pm_announced_has_ssk(struct mptcp_sock *msk, const struct sock *ssk);
+int mptcp_pm_announced_get_id(struct mptcp_sock *msk, const struct sock *ssk);
 bool mptcp_pm_has_subflow_saddr(const struct mptcp_sock *msk,
 				const struct mptcp_addr_info *saddr);
 int mptcp_pm_nl_set_flags(struct mptcp_pm_addr_entry *local,
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index b285bf8a7d3c..aecc758a3373 100644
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
 
@@ -1020,7 +1026,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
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

