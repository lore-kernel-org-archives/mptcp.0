Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655761;
	b=VldCMwHkuG/cmM/wbFkPWJfv7GbOezDUO/ysGuOPdLjPttj6TCAFpdIBrmy5hnsjcrS+
	 lJORCsBnsFDIGsfbQBOX85Xeo/22StorLuqGAviNlTVdOs7j3qFcGdebI/qznTCd1c4RJ
	 YiZ9MG9TuPYFCbjSt1/XhkqKRuAZ9ndllGay5V0BwTSqqNiFIKqbywXlOCHV7OVa8i3aO
	 I6vJCkjMt6KyT+B4OBPOHICXhc9Bad5YSQvd0atwjqe0o5owkD1W5tTQeRNGBUoFR1/Xg
	 VqxuEPrrwbrPUMpibOIE+3N0ZhxI1bG6nibaRyH5t6w+VuuhVdVHwlba4ip5q4SVK3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655761;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iV76jUtiwpGqr3npU8GIijMwi3OkTlo7Rz2EKO9ftIY=;
	b=wpkn4HoAdX4XdOegA5fqSokZG9/pEFx8HMuZ14MRAGIWDE43AqYFvt/9iB8ADc5jUwaR
	 7032T+LPSd+gRtqKChwKZZc0qn06Fk+KEBUVuqjeaN5v7w7QgyHe/IrZm86WgF2h7LPem
	 3FjjevhTU/4ygYpDQid+3b3IFQKMLsov70N+7ASdHjbB0avyZh66+cCQebCBEoVzjLVmK
	 Hs29qzf6l01YXcbASPpaZGrVylNSN/MRCedOeOlWCcc5DADhGx10Vl7rZbv/5zM46Wyuc
	 /c5IMhOIJgsRe9DcQopgiGFScyU8ukJ0jVQ/TgEHT62lAjQjzrYOFw3PsKNmHeyzDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0VgWaMu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCF4606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0VgWaMu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0191F0093A;
	Wed, 30 Dec 2026 18:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655761;
	bh=iV76jUtiwpGqr3npU8GIijMwi3OkTlo7Rz2EKO9ftIY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=i0VgWaMuCHili7Soph51MgwT+MNVYrUZLqO3mTPHMa423T3Nhvn5p3JPw6EClZtwn
	 T8/iXLfjvi9YKomHbUVWeuDb4hBnGlRqIf79CC14ijdgXTQcEWaPspy9VXzxvtWXnh
	 6A/vV66WeeUZiz45PHFkvmgWR+DyOVEmLMVymN8vn928huIiEmeWQxhEpWBy3DnhVc
	 C9kFgAdWyM8VBeElwloNjZzCwAUyGy9SQocMb644qJQ4p2zXsIXJ5/dT+/nY7wlT3x
	 tuUfFTlZb8VeL6HY8Aw4g7H+4yHIiu2RRzmT0/HiTBo6ozW16GoP5vmRG5gvvt8dfS
	 BTubCEh8IevfA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:33 +0100
Subject: [PATCH mptcp-next v9 04/13] mptcp: check MP_JOIN port before
 getting an ID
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-4-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5017; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Jrhpmytz0lHjlCjJLBNPd9CvclvR9uSJrVyM2lmYp8E=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/VkenUgVZboldWvldonVz0+9zco5NTfuv9RG2Tkd7
 26rNhse6ihlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiIixAjQyfL7KPPlvk352s5
 Nee1HNd/d7dA0K70zIf55Xt7j+1RmMrIMOXbBd6EhVN0VMKkObWnWhVFX/fXPLq6NLmvX0onanI
 mMwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When receiving an MP_JOIN, the PM is asked for the ID of the local
address. If this address is not known yet, a new entry is allocated with
an unused ID. This was done before checking the port, so also for an
MP_JOIN that was then rejected, because its port has not been announced.

A peer could then use all the IDs with rejected MP_JOINs, one per local
address it can reach:

- With the in-kernel PM, an implicit endpoint was created for each of
  them, for the whole netns, and kept after the end of the connection:
  it was then not possible to add other endpoints.

- With the userspace PM, this is limited to the connection, but the
  daemon could no longer use these IDs for its own addresses.

Check the port first, not to modify the PM for a rejected MP_JOIN. In
case of error, the msk is now always released in the destructor, as it
was already done when the port was rejected.

This issue has been found by an AI code review agent (Clashiko). It has
been reproduced with a server accepting connections to all the addresses
of a prefix, and another MPTCP socket listening on a port that has not
been announced: after MP_JOINs to this port, and to different addresses,
all rejected as expected, adding an endpoint was refused:

  # ip mptcp endpoint add 10.0.2.1 signal
  Error: too many addresses or duplicate one: -34.

Note for the backports: the MPJoinNoIdFound counter is only there since
commit 3420c0fd7e5d ("mptcp: add per-event MIB counters for
MPTCP_RST_EMPTCP resets") in v7.3: this line has to be dropped in the
older versions. The modified comment is not there in v5.15.

Fixes: 5bc56388c74f ("mptcp: add port number check for MP_JOIN")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
For -next: only with MPTCP sockets listening on different ports.
Not handled, and not new: this is still possible with an accepted port,
because the ID is then needed for the SYN+ACK.
When applied on top of "mptcp: pm: kernel: use announced ID for initial
addr:port", from another series: there is no conflict, but the announced
ID should not be overwritten. mptcp_pm_get_local_id() should then only
be called without announced ID, or with the userspace PM.
With SYN cookies, an ID is also used if no more subflows are accepted:
this is fixed by "mptcp: reject MP_JOIN earlier", later in this series.

v9: new, for a pre-existing issue found by Clashiko, while reviewing
    "mptcp: pm: userspace: lookup: match port in priority", in another
    series.
---
 net/mptcp/subflow.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index dc4a73d7baff..d6042b6b25ac 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -121,7 +121,6 @@ static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
 {
 	struct mptcp_subflow_request_sock *subflow_req = mptcp_subflow_rsk(req);
 	struct mptcp_sock *msk;
-	int local_id;
 
 	msk = mptcp_token_get_sock(sock_net(req_to_sk(req)), subflow_req->token);
 	if (!msk) {
@@ -129,15 +128,6 @@ static struct mptcp_sock *subflow_token_join_request(struct request_sock *req)
 		return NULL;
 	}
 
-	local_id = mptcp_pm_get_local_id(msk, (struct sock_common *)req);
-	if (local_id < 0) {
-		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINNOIDFOUND);
-		sock_put((struct sock *)msk);
-		return NULL;
-	}
-	subflow_req->local_id = local_id;
-	subflow_req->request_bkup = mptcp_pm_is_backup(msk, (struct sock_common *)req);
-
 	return msk;
 }
 
@@ -255,6 +245,8 @@ static int subflow_check_req(struct request_sock *req,
 			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_TOKENFALLBACKINIT);
 
 	} else if (opt_mp_join && listener->request_mptcp) {
+		int local_id;
+
 		subflow_req->ssn_offset = TCP_SKB_CB(skb)->seq;
 		subflow_req->mp_join = 1;
 		subflow_req->backup = mp_opt.backup;
@@ -281,6 +273,17 @@ static int subflow_check_req(struct request_sock *req,
 			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINPORTSYNRX);
 		}
 
+		local_id = mptcp_pm_get_local_id(subflow_req->msk,
+						 (struct sock_common *)req);
+		if (local_id < 0) {
+			SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MPJOINNOIDFOUND);
+			subflow_add_reset_reason(skb, MPTCP_RST_EMPTCP);
+			return -EPERM;
+		}
+		subflow_req->local_id = local_id;
+		subflow_req->request_bkup = mptcp_pm_is_backup(subflow_req->msk,
+							       (struct sock_common *)req);
+
 		subflow_req_create_thmac(subflow_req);
 
 		if (unlikely(req->syncookie)) {
@@ -2226,9 +2229,7 @@ static void subflow_ulp_clone(const struct request_sock *req,
 		WRITE_ONCE(new_ctx->remote_id, subflow_req->remote_id);
 		new_ctx->token = subflow_req->token;
 
-		/* the subflow req id is valid, fetched via subflow_check_req()
-		 * and subflow_token_join_request()
-		 */
+		/* the subflow req id is valid, set by subflow_check_req() */
 		subflow_set_local_id(new_ctx, subflow_req->local_id);
 	}
 }

-- 
2.55.0

