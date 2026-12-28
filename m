Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476450;
	b=hNeLrnoznPV4Nr3752eew5wi4tKYiz881zYv63bbPlTP5+CB4OYlhW2a1uLsCUjgD3+p
	 lR7R7vYKBhSup4SUbXPnaXQXsl991AcgV3hmzgtCd8MNrYhotkndl4goXIQe7QL7IVuSW
	 7OUpxHQ4VK54EqjmaCznyOqDggex8kQE2nmj7aJ+qHHdGRkn54A9l186gDJX9C+ZiyYup
	 FqYytIuSzwfYHE20jbDFZljx0ZxPEv5VmxqTtjq281mj0VAxu3CkpoholWhJgjbtNWTOw
	 XWy7jTzwH37bRjEEok9hGFoqCoThdbYi8zcxSFMl8bNUGxCNT3v+2H/XH36yqk6FucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476450;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zAYPUveuETqPYSnE+DEvVz/Ptcm/5Rx2Q5Y1PYiPM48=;
	b=e+kVMQkW+vvBbRdU1oiyYHybqc1k7nRIYaKVWFHctQM2XoJ8JkurVMRuEAnpPkSrStvx
	 IZwz7wMB4kiBELr90LWTkIvvs0uCbptQmgHPa7qAJo3WwvuNqbUHgy8Sdkz8KRXgLwGRf
	 YtmvpPi5emeTqaDHTy/QwpB6odptpQIdbLr4SvDLWbil6yHpA46kVHRCu4ErJy6WcZGiI
	 txSAn70O1sM7L/g5mXHHxd1JKru5bY5zi8DD110LXxpSxyjir9pxoEFzzE7xPl4nIAdpa
	 tKa9g7tG4cp7O6Tal+CgMprRQogEDakjCTGd/DMqJwUGss4wXYIKoQ0PyweT/L9ZsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/+d3I3C";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B649D606A686;
	Mon, 28 Dec 2026 16:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/+d3I3C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1391F000D9;
	Mon, 28 Dec 2026 16:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476450;
	bh=zAYPUveuETqPYSnE+DEvVz/Ptcm/5Rx2Q5Y1PYiPM48=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=h/+d3I3CphLXuOHKQvw0+T3bdEl1Oz20V5t4BCIXebqFWtNQ6nWkgXydcGFD6raQC
	 IiKlN6vGufZ0HUmhQaIMdb5/lGIjJ41/BiEoTB4jpWSaLUYLOCJd9tpE9r8iv/9CC6
	 2hIGiFRfFvyhaUgEG6pOuV0copUB8K1vIVi26omryAH2pmtmHbQGJAk/ebc3RX0H/+
	 SYQkCJl7RAlBQOcolcKqgrzQTPKwoeeZ+2Rn1NALECkCshYuwKl8dhxWG2lLflR3Zl
	 jdq2I/R+9jxR3DbBzsjK0yhhK+iVCiSmug6hb64E5QhHPGB4cJvDbbDBn4gpO1u64h
	 SgY16zz3pYbPw==
Message-ID: <74f5e152-6776-44ce-bf54-8967f3e97b22@kernel.org>
Date: Mon, 28 Dec 2026 17:47:23 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next] selftests: mptcp: turn forwarding off in the
 test namespaces
Content-Language: fr
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261228105605.3800235-1-eva.kurchatova@virtuozzo.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261228105605.3800235-1-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Eva,

On 28/12/2026 11:56, Eva Kurchatova wrote:
> A new namespace inherits net.ipv4.ip_forward from the host. On a host
> that routes, "invalid address, ADD_ADDR timeout" in mptcp_join.sh then
> counts 0 JOINs where it wants 1. The SYN to the unreachable address the
> server announces draws an ICMP error instead of being dropped, so each
> ADD_ADDR retransmission starts a subflow attempt that fails at once,
> the unreachable address uses up both accepted slots, and the valid
> address announced after it never gets a subflow.
> 
> Turn IPv4 and IPv6 forwarding off when the namespaces are set up. IPv6
> forwarding is inherited only with net.core.devconf_inherit_init_net
> set to 1 or 3, but clearing it costs nothing. mptcp_connect.sh and
> simult_flows.sh, which need a router, turn both on again where they
> need them.

Thank you, the modifications look good to me, but I have few comments:

- net-next is closed, so you will need to re-send it next year:
  https://docs.kernel.org/process/maintainer-netdev.html
  https://netdev.bots.linux.dev/net-next.html

- Your Signed-off-by is missing:
  https://docs.kernel.org/process/submitting-patches.html

- Why not adding these lines in setup_ns from net/lib.sh?

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

