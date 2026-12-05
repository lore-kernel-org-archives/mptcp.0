Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453342;
	b=XUfTaMRYUpHDXeQmmjKlcVZ9nkJMgWvYIpBhrnksCQ+w0UhnKxDahahUCXSEQtWUF0g+
	 D24dldYtk+/JnZwa9Ld+uwctpjDlqiSUBYfP3GuXz8k9k3kJwf5oFvX4bNrSzddl8o32K
	 ATnGT4G5E0Zkg6m3FCSleO6gfZURT4Hc39VoBpLWcJGAT+8Jn3HP+CMJsSFZ9meRjlFav
	 nCEldSiWshQc5VZP69mu5x4XgHhWz2AbgbuV4Ui+ONhrs8SCnSBbWOoLIQBkP3UeLtep0
	 4qx20ffPPuOAEi5hWFExIboT40JW0zvnIaFHykE9pd++VLMVX08KzM1nvc1/Dwnlqjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453342;
	h=Received:DKIM-Signature:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=vGsqXWRkLMcEb2dirdkHtF0uyx4/kerTUzvE8/B2N5A=;
	b=nOX+LiLN+epBcnPrigL70NO5rK21eLXauVj5rSZ+U6bzrKlrQpgSI5SbogCt7D129cJ1
	 AkYcJT6ewKT3gOJqgplc7NkudbctGvPmm4Z0XkwithNudVhRx6q7chlkUEnVSyg/B/Y9o
	 hfsNWOx5fW3luXtwXlT4XTI3+9BteL23+2n3Ny8DOKVxsvPdAf2Fb2uqyZCwAO+KzK8eQ
	 EtplYQv6BdaGPezmtyBlV0NEe2wnU/rAXwZ/yFqMggzuM/DyslN+WTNeRTWXUf+S/AONU
	 L/PAAB4K2cr5gxwBQ/MayvHigLjxI6ZNk8AhKGAQel3ZVp6JKB4O+HTECJKHqxYzrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F8/mW18q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D321B606A322;
	Sat,  5 Dec 2026 06:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8/mW18q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE9001F00936;
	Sat,  5 Dec 2026 06:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453342;
	bh=vGsqXWRkLMcEb2dirdkHtF0uyx4/kerTUzvE8/B2N5A=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=F8/mW18q1JeHiFpdgGPVdhw+BOo3Kvm6I3xdXaicARit/EVvHhOnS7UU48kVz78MO
	 weZQb2QPBoyIY15/sC0f0t/gymAvxHFi2leMwj1VOxDTkBx37Pq8+MKiMR66vV+3+c
	 E3Xwg3oK7FykZr0Y73fYKrDucBwBpSukNXDTE8os/LvTevvaurOO7LnPHoLu+djdx5
	 ++j4l0JAzQLYviTPv+L9K8xdwOzKWjJqcyzdD2dwOGO6Fa7JJkXGU0KkPuh+b7WIH7
	 O/20q7rkae3sTJvYDSzGTVv8MOgAa9KNcVQdPEJaPSD3xa5baeHbN6oTEFgi/wfUuR
	 gIFGInraa15LA==
Date: Sat, 5 Dec 2026 07:48:56 +0100
From: Matthieu Baerts <matttbe@kernel.org>
To: Shawn Shao <shawnq1@163.com>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Message-ID: <21421b87-d0b5-4e84-abf6-4306fc38de7a@kernel.org>
In-Reply-To: <20261205054241.2964578-1-shawnq1@163.com>
References: <20261205054241.2964578-1-shawnq1@163.com>
Subject: Re: [PATCH] mptcp: reject negative MPTCP_INFO lengths
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Correlation-ID: <21421b87-d0b5-4e84-abf6-4306fc38de7a@kernel.org>

Hi Shawn,

05 Dec 2026 06:43:09 Shawn Shao <shawnq1@163.com>:

>
> mptcp_getsockopt_info() reads optlen as a signed int but converts it to
> unsigned int in min_t(). A negative value therefore selects the full
> MPTCP_INFO structure instead of being rejected.
>
> Reject negative lengths before the zero-length check and unsigned
> conversion.

Thanks!

Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>

While at it:

Cc: stable@vger.kernel.org

Cheers,
Matt
