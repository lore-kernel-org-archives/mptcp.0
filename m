Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638205;
	b=e3LDdtF6StQjUTS9Nf4u/4esfOsmU3J1MelaH/sLEcq2H7LzWWrkSViZgk4ePar3Y1s3
	 Bze4FlwTdYhvV27286z4pi9ytyKh8vfuu/xvdxwnEv93HN4QY90TJqeEOE5XRa8d1A7V9
	 5J/MI2bkhD3CZ/DjFJta23l/9mggAqA6Ii96skZuKREFZUCk7H9o8VdkD0RrL9/0SoDLs
	 w9aKsBs2k7K1xlJ6sn7I3timDq0zfkGqoK0jtSo0HgORWMVK7BbUOVDheYpfBa+hg/cbS
	 rsbcAbza53uyzhfBzXYsEcChTnJrHaJ7tsyxUPlWj93TnIOslkobz+jq9DGFLRmvLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638205;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yuTYBFupgsmBRBJi9MBGh+DkrsY71Au0gM7PT6WDwJc=;
	b=AyKAVG5JIM+gCcTWkF46dIGctm99daZzhU0cyHsf0frtQRzERaT9faWG4Br7RMYrrKlb
	 xTS4xq2Df6AX2GEcaAUEmeVwBhU+Ym254MTMNAYo6EGJCCQKgQsVKgxDOMrRgwgxqi/8B
	 SRi/blebf6cLF8hM9p1UYtYJoxtvaT8jiSXKH1NJyldTdDEelVyFUakae7T81mlj+rNSJ
	 WkQDKkwodYEkH60RDHZiXPZodLg+Ae2CTm/yHHx/shzIhMt4FMNNLN90tAM2mWYaRRQUi
	 40z9ZhulUYINQE459Pf7j2iE4FkF7EM5cjKZe8Th9k9FVOxUpu6CKRIpeDqeXqPzkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN5YK0Fp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E338606A31D;
	Mon,  7 Dec 2026 10:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN5YK0Fp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1250D1F00A10;
	Mon,  7 Dec 2026 10:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638204;
	bh=yuTYBFupgsmBRBJi9MBGh+DkrsY71Au0gM7PT6WDwJc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PN5YK0FppSiJKmB+ZEY2uhrrZqvlm5+6zNST8JFbJqtKrw29gb1976IMCfejUh/+t
	 jWG7jTAaBKAlQt2NFJpVB64rBYswVBE8jaHiyadqbPf6REwU5fg0cY9mHIFRMCD1PK
	 ZMu0b/NSxqQpJTFJeyQ4yx/O8yrD8puy//9s4jZVEzE4ZD6CDxIIUzMWmN4S3ifJB4
	 4M+4np2hwK8YTrcefQzymDCZoaG5E1C2auA9ofBWmC5FQzUJkSWrPssuUdt4gE7XgT
	 h3Opr6aimCkCrXq4oWBOv2Vjqg6Cn2tjXC8zxBqgl4wdvpL0rLYPVzZmOQdnXaZEev
	 czWE5R68EoUFg==
Message-ID: <77750b1f-02dd-4abc-8c5a-ad40fc32eb17@kernel.org>
Date: Mon, 7 Dec 2026 11:09:54 +0100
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
Subject: Re: [PATCH net-next 08/10] selftests: mptcp: sockopt: drop
 unreachable FIN accounting
Content-Language: fr
To: netdev-bot+sashiko@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, liyonglong@chinatelecom.cn, shuah@kernel.org,
 fw@strlen.de, netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org
References: <20261204-net-next-mptcp-misc-feat-7-5-v1-8-1449de51adae@kernel.org>
 <179650825388.3148.5503592824533064994@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <179650825388.3148.5503592824533064994@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hello,

On 05/12/2026 23:04, netdev-bot+sashiko@kernel.org wrote:

(...)

> [Severity: Low]
> This issue has been reported by Sashiko and not seen in CI environments.
> Yet, it could be visible, especially when the test is launched manually.

(...)

> Could this be described as a cleanup with no functional change instead?
> The "could be visible" sentence, and possibly the Fixes tag, could then be
> dropped so stable tooling doesn't treat this as a flake fix.

Indeed, this paragraph, added when applying this patch, is not accurate
here: it only removes dead code. Yet, I don't think a v2 is needed just
for that.

(...)

> [Severity: Low]
> This isn't a bug, but total and len are size_t in connect_one_server().
> Should these two messages use %zu, like the existing xerror() call in
> do_getsockopt_tcp_info()?
> 
>     xerror("tcpi_bytes_sent %" PRIu64 ", want %zu. tcpi_bytes_received %" PRIu64 ", want %zu",
> 
> xerror() has no printf format attribute, so the compiler won't flag the
> mismatch.
> 
> Also, xerror() already appends its own newline:
> 
>     vfprintf(stderr, fmt, ap);
>     ...
>     fputc('\n', stderr);
> 
> so the trailing "\n" in both formats prints an extra blank line. Could the
> "\n" be dropped from the new message and the rewritten one?

Yes but these error messages follow the previous one: not worth a v2 alone.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

