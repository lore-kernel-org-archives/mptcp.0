Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616788;
	b=zbhZpyzeEfmA8cWI+YuQe4dxz7fWKAZb8NARJJUSHVijDYC8SUJZgB8dJmFMaupYD9lj
	 Fszris5Zs1WjbFNID32WAGVRd5vdKI+AizgAbq8OJEhksZAuA62tsTPFlW0vWtAgSUT5l
	 dBY0mxqfnBQoi87XLEC/QmDdt9iok0+z6QlxDqW7qEk4R1spQeQg3Lro6BeRucxExikph
	 9p+CDf/p9YggSqLYTvHT0xytT0NDvN6PP0TicQLsV5HDVlpoZXI94U+vF/bLWqxru4/MH
	 InYZ8Y9/Z83OCa0LlmWGXSA/1ubWLu6ncmU4CN7nlqiXfrb1fF8/sAEB1qjkE/E40Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616788;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=peY4sobmwVDM5qymOkhhaF7C7m3pirgypLTtisQYbKs=;
	b=X2LsAy6h2/uk8ky+IFS0PWdt1u6KwPaDsfgVUbTzCO/tWJalOXPJfyf/fH3FBuKhSw/c
	 MmevlJ9gwF7Igot8E+JUaVVSJ/+ezhzj8EzF0oN+6upl7cZaCLHb1nbkEzgV7ouDE9t83
	 8OGgxC5Q1InkesEarJd8Blox+FEsOxPu1d/llK/Pn6lx2N1Q4jRumyg6rctPz2S2Bk1qZ
	 pZBKp7vY0EKdvmBzUWe+TJjBrflGaPVLK79r4lnRJPflHHwEDAQyWNXYXv3M4vIRMBtI2
	 lkzjMlG883yZtp7UikyhAlcAjiGXcznjk4CRjyBaOj+k4LWEJszJ0osc9sgmT4kCOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jz90VgLa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012EA606A332
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jz90VgLa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DAC91F000D9;
	Fri, 18 Dec 2026 17:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616787;
	bh=peY4sobmwVDM5qymOkhhaF7C7m3pirgypLTtisQYbKs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jz90VgLafGLQ0kz7PiJTOSbVEx4FlkwFbZaXVFSk0VCVxshs9fAOlZKxzHuWEdhsG
	 b2vNehTm8vyUGsC6Mx2Y7H4eIO1F5PLl2ma5RJ3MvIW0aD8KU58W2wFSQ4yosow+2Z
	 gB9clz0eneN3rupY6OmIxSlANXEjYr1JpCaI+I6VRrEyjYKlf+4FskovBa3TLfILAY
	 +dTeYlhI46+9vs2N6z/K3GeSr5tXW7PyRV7wXW1oS8vj3+7bw+S3Z0m4xooTh8H7Ci
	 B6YViPZMmR6XIL0D7geIB6pPu5zXfPBvibrxzSd7s+IFyVNwvTbM4BNmWxpQczhaER
	 ApANDUNS0iV9Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:25 +0100
Subject: [PATCH mptcp-next mptcp-net v6 12/15] mptcp: pm: restrict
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-12-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=diNgDksfHlCHj12ucqFDhh6xZe8QmzCAYKr19nk5au0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS1qz1v6QSaps79x7/46p2USf6XV25yJv9W4NfaYYl
 Mkgn5jZUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJGKKQx/pUo6xCzqxIIzNdS3
 5O0s4VHlvtG/rndi0fk72iVXVVimMjJ8CC2YVnXAlF1U9POPHWVRzhN65cJnf8m7/XPKs6WP7C6
 wAQA=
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
index da92e8add689..a2597a101db1 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1174,7 +1174,9 @@ void mptcp_pm_worker(struct mptcp_sock *msk)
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

