Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110773;
	b=E00CRzmKkWsKQnjqmIwNSTMRIf2esmy4J7w2yN7rB2w7d8XHzJPi8wO4OlDRA2vrwCSE
	 nO1rqZ2O0WWycXEXCisOk2MAeHK0Jk1prr8Y8+G9wmtDC6bnAjhaY4MXxhU3HNcrSuwti
	 N5aYPNDGArpFQUBDjOstny5pOE4C0z/BSgdKepAqsltKT1fwxPXey8rB7xRamDvpw6zKU
	 6qUqunWUWl1LArH/YMMTj6deA1gXvWNPMef6q1WQpcV0MA6lw5BTgeV/RPlzQJUnh5jDc
	 h81f6nfQBpxt7II5Ab24DLPmC/WdgeCctN3rGsNL3yEjTK9UcBLGLuOFkHs5YeA200g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110773;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2b9l3JYmAVrN/J4xY0NrYPtJmZ+8bk2aELbabBmUOS0=;
	b=jViU/ctVjABVXjBklM1+dvBX94wjNuh6UkiilndFMepICfutreugEXgBc92+jFNcjz3z
	 8+r/ZMBGoK/oWrjnAnYviUZYc3ZcT878fmOxs3/B4kwrnbATTzhxrWB3x6z3QLqI1jfWx
	 cfTPCXYHt5znyXr61j9bdtwNfjcwoHcg2Yl9GNee/v9F6xuHzbxoSFVXga52tu5EpXsT1
	 s7g25TQvkvhjBY9odBcct8QawLqYTzp+6hcIRyBJ4mYNhq6aL+5PeZ5eCRq0AY6oPocWa
	 yqu/3F3MMcdwa9oOrjnU4oYSz/Kq1ZIt29lU/oAZGSsMOd8faut9tjlqx63FIOnAReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYb1DhiW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD36606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYb1DhiW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D461F000DA;
	Thu, 24 Dec 2026 11:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110773;
	bh=2b9l3JYmAVrN/J4xY0NrYPtJmZ+8bk2aELbabBmUOS0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kYb1DhiW8etMvSiv2I3tJIYLuQW7nI5yLKMAELqOk313eGa3uIZMoVGmNhzKx8Dy0
	 F2caCP37lhdFzMH7BSideFUszqjvO4ta31enCRd2rEPuUHXjsXoGWb5YxR0UHM6+5O
	 8q1K8+GYjJsR/UAXr5f8mG9SD0cLHmUhkx2V4RMpk8UtBln07yIvbXHguuxLmNv+Ls
	 MGXp3Bf+iOV8MdMWcCNtrhAfGEHukXF2FMq21ZWyzOS9SNiP4Ut96xZ2ogPNmK09fJ
	 FXtkqbj7MlYjhoTY3MdQ5WcCLC4NeuIbbgH781KA6QF24k5OngsQ9P49iZwUdKSFF9
	 j1JcA/seZ4puA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:09 +0100
Subject: [PATCH mptcp-next mptcp-net v9 16/19] mptcp: pm: restrict
 in-kernel worker actions to this PM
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-16-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Mw0Gi9To3SHQwqrLZdboVjs1DIAvtsZ/9jzH8gNMxFg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/il396W1Bs2tF1267+nhSkW1Iu6qd7VSf+Z61X355
 rHXhvN/RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwERkQhkZtn/bmnlw+4fDk7eY
 btwY6rF3k//Jrrr5LCsagoobrZX8HjD8s0vhvho0NVBjWnKjzSWmhQKfUy5HZPnYq00xV024+6y
 QGwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The in-kernel PM worker actions are only scheduled by the in-kernel PM:
no need to check them for the userspace PM.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Not handled: a mismatch between pm_type and the path_manager, if their
sysctl are modified while a connection is being created: pre-existing,
needs root, and only for this connection, where the worker would then
only take the PM lock for nothing.
v3: use !mptcp_pm_is_userspace(), to handle WIP BPF MPTCP PM
v5: for mptcp-next, without Fixes tag: these bits are never set with the
    userspace PM, so not a fix. (Clashiko)
---
 net/mptcp/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 5381bb6d9209..ec9543e5ad9e 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1189,7 +1189,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
 		pm->status &= ~BIT(MPTCP_PM_RM_ADDR_RECEIVED);
 		mptcp_pm_rm_addr_recv(msk);
 	}
-	__mptcp_pm_kernel_worker(msk);
+
+	if (!mptcp_pm_is_userspace(msk))
+		__mptcp_pm_kernel_worker(msk);
 
 	spin_unlock_bh(&msk->pm.lock);
 }

-- 
2.55.0

