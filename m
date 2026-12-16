Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421202;
	b=2dwWUReOUKu8WRAUP+weZFm8Aa/mFrVuVZDJc6rD2uOoTy6ijfCGlGdH8fkTnJBlH6u+
	 OGVEZtNFlWrfjVC7YfJUXco9eGZi3Pnb2O+Pz344iRHNplHSNgbjhfFIVeIxbXHvj1JDV
	 UnYeZP3wveWec0SNegdXgn2XMReFxiUjc0B4KgOdtQzvfp9/StSAlNeIBtyRBaekuvm5z
	 jOPqbAlmf9hZtkeCNEOudNC/T5mnF8FT5JStCuNuVm9+jUMKZBAOwZCJQzvDA2jLa+0Kf
	 glxRw59Whp4Cv9QfPTrDZMb8SQglhxRmAubPu9eGln1IqyzFrMuVOC5NU5gRxqXJD+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421202;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=n9CSib10x7Kse89UKXLLDZvR9LW0jY3LCGSVWb6Trj8=;
	b=YdqFCmdirERlHqX4l2UOiX0z9pgdO8/1ZjI02fc6LB0r0JNGi9eWLRTeify0rW2+cJWd
	 z3BSBHeascQDS5LWm9VRN17k9lZVe/Z+kBHrgv6jvwITJ5wi6K/zJqU/icsw5Gh7ZF7uh
	 Ayk+5kzczrBvWIsF9oTjlTo+mDt6Tr9IQMhlVI+bId9Po9ZGkUQzkjhYGo4WZvhowbX/i
	 y+XTz13duHNMQ0f1S72pFozujBlJPS3OzehQA3lm20FQBdW3Khuldl+EoUYGSXdxyylsx
	 zhHolC2OQVCv7B+NBhJ4Wcx/I52UEennR6InZGmJOppsp1Kjvko4cD7A/AgU3Wgja+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD61a8Kk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE55606A31D
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JD61a8Kk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4AB31F01562;
	Wed, 16 Dec 2026 11:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421202;
	bh=n9CSib10x7Kse89UKXLLDZvR9LW0jY3LCGSVWb6Trj8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JD61a8KkkgUCaDggipx9ZPqRhbmW1dGOrOdRMim1ZP05/594hVGjOHs186UVWz9sk
	 0deHbvRSk6RHrHmK3VoLBLC8Zo3Rg47spJtzQnAFAXOVCYUd5f3ldCmdIBj9uMAEGH
	 a0P0aLFlM/2f3tCiZ/NY+gD/ugnOeo3tkuAGYFfE7vk/NQwdp1LwhOpohKVyCaDkiv
	 V93Tx+P4F5QRUHVdCPYT2lYz/jaPdqxv3mYiz4QNNafvIDbazRcuptS16gIKIlEEqI
	 L1KEePqBkEL0Rc8kIAdPg9I4Yqqh3Zeb+sLRyWpBnK6ueJeTEJJk4fFhqoV3tPbATg
	 uJPabmT0NYNaw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:43 +0100
Subject: [PATCH mptcp-net v5 05/12] mptcp: pm: userspace: ID0 is not part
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-5-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1812; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=+959oHMVbAu4WB11w6aZB84Q4miCYOOVQ3THaPV6l+A=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKjoqtOfuv53JwPziYCtrYIWtbPQZY91G1u3PS7OtV
 SxE8qs7SlkYxLgYZMUUWaTbIvNnPq/iLfHys4CZw8oEMoSBi1MAJvL8FsMv5tSqb+9Sy7aJ/bt8
 InXv8g65ylPRHLPX/je5pqniYXP4BsM/k/Ta/5X/V0+dtfNtw5qfnGqFHl235AoYv807dm1rxjR
 9JgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The PM's local_addr_used counter doesn't take into account the ID0,
similar to what is done with the in-kernel PM.

The ID0 entry added when the connection is created is not counted, and
it is not removed when a subflow is destroyed. When an ID0 entry is
added later on -- e.g. when a new subflow is created with the ID0, but
the initial entry could not be allocated, or has been removed -- do not
increment the counter either.

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not fixed here: no decrement when an entry is removed with
MPTCP_PM_CMD_REMOVE: pre-existing, addressed by Geliang's series:
https://lore.kernel.org/cover.1782513313.git.tanggeliang@kylinos.cn
v3:
 - split from patch 1.
 - do the same check when incrementing it to avoid a "leak". (Sashiko)
 - use a new dedicated helper, clearer.
v4: move to one line when declaring is_init_id0. (Geliang)
v5: no deletion part: ID0 entries are no longer deleted there.
    (Clashiko)
---
 net/mptcp/pm_userspace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 109e3df2eca3..4811de67b3b1 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -105,7 +105,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 
 		e->addr.id = id;
 		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
-		msk->pm.local_addr_used++;
+		/* ID0 is not counted, like with the in-kernel PM */
+		if (!is_init_id0(e))
+			msk->pm.local_addr_used++;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;

-- 
2.55.0

