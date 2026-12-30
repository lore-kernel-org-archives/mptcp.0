Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656604;
	b=Ibnm1xEUyfTVYWpddzGjVeaBIw8Bpxk/7VmcVSKqcERgrFamx2kz4yYTS1B11gFvNhom
	 AQ0xeM+0OYVSBiepLChI2/txtURRauWhV4YV11VKVpAcsCswviuIcs058NRfQt+cmHZ6D
	 jjQj5ZuN0n9Y4pCSN+oqlG7i6GKCm1XJHfkRx+yCvNEn2omE84go/hS8ul2icfY0wbdVX
	 BuKklZx8C3zZp9obRxuLqMhEzKOqu1lXa/Ca0x2nlMI1Zo2WPXkhVpHR2JrB214zgvMCz
	 WAWMH9yemqpJRmNpxS5s+8L56ZGejDLbO1+hVT/wuaGzfz+vZIyBbWsvmB/NDE3w73Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656604;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tefmxij+J8uOkp8aziwj/lAAZc7Bn9X9gDafdS9CI6M=;
	b=et4y9lu6CtzSN0lICYKl/fg1V8s7dT3Uj6dRZh/XbS6RNcnkJNo4WoYzegnxJ5BBO8jd
	 G4qSa8yXRc5ETycUzUuQ6KhhlFuoeqyuti8U7XMzwDeOtr9bbUr5Qvm2oPIzTmOAR1Iek
	 JouHHN7GRKCNLN3+Ekg0/L+Pyjac3938yPmZJVAPPUi/X1hXhs9Cw0zqhfRSgoYgsWkIy
	 X5Zwb/EpGUVzDqwQqUdYQNhtRe4jp0w54Aye5dpEmGKdlqZHKxJVI9nilFHQ8i0tSbwvM
	 vH0CY4cnx4ZBBQ5t3hTohxCJxar694sELMUR+TnxsgyBbz1/cbWAB4koArs4PDaffYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVj3yeAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D93606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVj3yeAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1AB1F000DA;
	Wed, 30 Dec 2026 18:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656604;
	bh=tefmxij+J8uOkp8aziwj/lAAZc7Bn9X9gDafdS9CI6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LVj3yeAJX2Wd9Nkh1NoYOmeiOKWTudXhWwvcNODWm+AAPHJHI1luRCooHdHsnodq1
	 2nAc/G7f3jJAfNdmHKW2+hzBVQkggOE2aGt7JrW9PhB+Uel6oxiRTK/JDLCHFReg4R
	 oFLNY0Zt7l7b98L5Rw0ebVLIQyjjLRcrm6+Ajq4rLk2OqGT7kvfG8y7gOowgs7uUEN
	 C9vqkrH6HknUTaFaHv4iBawnOPYcLrQT8xvlIhd5rlWIbUV6YggOA0N1u4iUJK5vFD
	 9c5gVOgFcwN7camhwXYAJJPLaYYhHrjeG8O1M1bNyvT2tQzJtOzYRUZlL3Hsz8R9f4
	 FmSdnGreIyaLA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:43 +0100
Subject: [PATCH mptcp-next mptcp-net v11 10/21] mptcp: check the port the
 MP_JOIN was sent to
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-10-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3749; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TzUWitPt5cBgnJ0aT6SKF41tOLOP3AOFBIFOm6FhHFc=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg7yZDhgbK9pPuJypk5SZIfRy0UnrObu4FFx3JYU11
 Mx57bm6o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCIHAxgZlkcEKj5axvIpy+7C
 1c2bjGMn7N9iUOjz7ETStFsJF6u23WD4p/XpR9AEN4fkSV86rzVNORzN7Hb+v2fdZVkJRgPlLJb
 zPAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

An MP_JOIN to another port than the initial one is only accepted if this
address and port have been announced. This was checked with the address
and port of the listening socket, which might not be the ones the
MP_JOIN has been sent to:

- If the listening socket is bound to any address (0.0.0.0 or ::), the
  announced address was never found, and the MP_JOINs to this port were
  rejected. Only the userspace PM is affected: with the in-kernel one,
  the listening socket for this port is created by the kernel, and
  always bound to the address of the endpoint.

- With a transparent proxy (TPROXY), the listening socket can use
  another port: all the MP_JOINs were then rejected, even the ones to
  the initial address and port.

Instead, use the address and port the MP_JOIN has been sent to.

The first issue has been found by an AI code review agent (Clashiko),
and the second one by another one (Sashiko), when reviewing a first
version of this fix. Both have been reproduced: MismatchPortSynRx was
incremented for each MP_JOIN.

Note for the backports: there is a conflict without the previous commit
("mptcp: pm: kernel: use announced ID for initial addr:port"): the same
parameters have to be modified, but the helper has another name there,
mptcp_pm_announced_has_ssk(), or mptcp_pm_sport_in_anno_list() in v6.12
and older.

Fixes: 5bc56388c74f ("mptcp: add port number check for MP_JOIN")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v11: new, for pre-existing issues found by Clashiko and Sashiko. For
     mptcp-next: not urgent.
---
 net/mptcp/subflow.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index aecc758a3373..4a76a43991ed 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -158,7 +158,7 @@ static void subflow_init_req(struct request_sock *req, const struct sock *sk_lis
 
 static bool subflow_use_different_sport(struct mptcp_sock *msk, const struct sock *sk)
 {
-	return inet_sk(sk)->inet_sport != inet_sk((struct sock *)msk)->inet_sport;
+	return sk->sk_num != ((struct sock *)msk)->sk_num;
 }
 
 static void subflow_add_reset_reason(struct sk_buff *skb, u8 reason)
@@ -269,13 +269,13 @@ static int subflow_check_req(struct request_sock *req,
 			return -EPERM;
 		}
 
-		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
+		if (subflow_use_different_sport(subflow_req->msk, req_to_sk(req))) {
 			int local_id;
 
 			pr_debug("syn inet_sport=%d %d\n",
-				 ntohs(inet_sk(sk_listener)->inet_sport),
+				 inet_rsk(req)->ir_num,
 				 ntohs(inet_sk((struct sock *)subflow_req->msk)->inet_sport));
-			local_id = mptcp_pm_announced_get_id(subflow_req->msk, sk_listener);
+			local_id = mptcp_pm_announced_get_id(subflow_req->msk, req_to_sk(req));
 			if (local_id < 0) {
 				SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTSYNRX);
 				subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
@@ -1022,11 +1022,11 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 			WRITE_ONCE(subflow_req->msk, NULL);
 			ctx->conn = (struct sock *)owner;
 
-			if (subflow_use_different_sport(owner, sk)) {
+			if (subflow_use_different_sport(owner, child)) {
 				pr_debug("ack inet_sport=%d %d\n",
-					 ntohs(inet_sk(sk)->inet_sport),
+					 ntohs(inet_sk(child)->inet_sport),
 					 ntohs(inet_sk((struct sock *)owner)->inet_sport));
-				if (mptcp_pm_announced_get_id(owner, sk) < 0) {
+				if (mptcp_pm_announced_get_id(owner, child) < 0) {
 					SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_MISMATCHPORTACKRX);
 					subflow_add_reset_reason(skb, MPTCP_RST_EPROHIBIT);
 					goto dispose_child;

-- 
2.55.0

