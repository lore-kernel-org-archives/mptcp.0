Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616782;
	b=PB58gBoG6FiYPL+vLIze5d6PpYJMrv9aKORWe011bwJhOVROVmS+Lh1IzVxwB+sNTcED
	 YOXXSOgh9gQH/3YRa+YehX/VglhHuqn3u9QG5OfbyqTmyKssol4v9qeaOXdLHvAl1XbVe
	 8Mka9H5HjSvsiwWcwOJbaFnPnmdS/P3djJ0kuWNTmNABOY6ksKpESRxCu3rrGRFVyndT7
	 xisyj3SNjhsImluLVVtoC5HTbSagi+gi4e42gLY6wvqjYoDJZydXPVBV4FS+nOpFlJGPn
	 hBu+fIuPXA+9mKzcaB3l3npmS3uc60XcLr8PnKSOOPPAyBLtDNZlLMHC+Gx5ygpTNZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616782;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vAL9dLMGoGD2FZ17qAoZFek659T3Q80NV/niheQuJ4s=;
	b=ur8PEiMSwu7L5HumclPMB7t8+U8kIXmkfME5aqeJETd4sJINCbK5JLnJB8Nre8aY3agq
	 8lVlLqnPk1l+bluuBwW3pGZWCg7bUPvWUy3tp88LVyxJRROYlwxwZxMRfH4h2/fOTHjrm
	 T5AJfhDtLrYMzdGzhhKhK14E3tv8pMYtuVQBUjZUHEybN6dkoIUYLkRxI0kcNWmv2O7Dx
	 EOicYmOMdyCwZfbAx7CW5pYaXemXIMzLOM9YNWsAvYTzv4LDbRu0v/LI5VB3Hjl+O2nhM
	 UWm0ytTfqeudVo+yUNMPJ1j/YvGjnKW741fRtCs1mJtMzV09RUjhZZgXB9JiC2VkgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYTKBJXn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA1F606A337
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYTKBJXn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B25B1F000DD;
	Fri, 18 Dec 2026 17:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616782;
	bh=vAL9dLMGoGD2FZ17qAoZFek659T3Q80NV/niheQuJ4s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KYTKBJXnpQEEPDbpZapgi7PCv350Hb8x6DS1zO+Ap5iIYAs9gvSaXTbIK4d1Gz3Ff
	 RrXXuyeR0wHIVkBMP/9SRp4cZA3Ol/YWBsHuQuqXCrlXRbNOrNfsUPFr+xddaba+MI
	 2JPuCEgfCawl71msz3FGKOVFwrCaE200nczpiJTtfczNDJkZG50TqTkf152imSBnUF
	 UnzuspqhByAxZoJ1CphyLweLdGkkhmA+fY0c2IK89ule/0S5zBgN/lXe5wVyL2ni40
	 cW5Z2T4QAQPYwAzBj0PZ/eR/R+QnPQmpViTQ/dYyCT8cGBwk0TwLR2nN2nj4qjsyT8
	 v2U1saCbu5fZQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:18 +0100
Subject: [PATCH mptcp-net v6 05/15] mptcp: pm: userspace: ID0 is not part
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-5-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1851; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=1DMAWLTPqBBh0PFXEzJP8SV9vHNTTIn8jsyI42JWnyU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVSxr23nqm3i9yJL4y9YHHjQt/P7RGzUtbkbGbWe/mx
 On5MSvbOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbSx8LIsFBp0zZlsfAfX+6G
 uEw9900zLvlUTWHNBmcV7zczewOO2zMytB3f2H7moO6enqMePM9iJ7OLiDte3nva/WP4+fuewsa
 3mQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The PM's local_addr_used counter doesn't take into account the ID0,
similar to what is done with the in-kernel PM.

The ID0 entry added when the connection is created is not counted, and
it is not removed when a subflow is destroyed. When the same entry, i.e.
without a specific port, is added later on -- e.g. when a new subflow is
created with the ID0, but the initial entry could not be allocated, or
has been removed -- do not increment the counter either.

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
---
 net/mptcp/pm_userspace.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index bf7814149fe4..cb14131fbdf4 100644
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

-- 
2.55.0

